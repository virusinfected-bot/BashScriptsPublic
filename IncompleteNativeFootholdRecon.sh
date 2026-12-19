#!/bin/bash
set -euo pipefail

id; hostname; uname -a

BUILD_DIR=$(mktemp -d)
trap 'rm -rf "$BUILD_DIR"' EXIT
cat > "$BUILD_DIR/Netlink.c" << 'EOF'
#include <sys/socket.h>
#include <linux/netlink.h>
#include <linux/rtnetlink.h>
#include <string.h>
#include <unistd.h>

// Define the request packet structure
struct {
    struct nlmsghdr nh;
    struct rtmsg rt;
} req;
main() {
    int query_routes(void) {
        // 1. Open Netlink socket directly to the kernel
        int sock = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
        if (sock < 0) return -1;

        // 2. Zero out and populate the binary request headers
        memset(&req, 0, sizeof(req));
        req.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtmsg));
        req.nh.nlmsg_type = RTM_GETROUTE;                  // Action: Get Routes
        req.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_DUMP;   // Flags: Request + Dump all
        req.rt.rtm_family = AF_INET;                       // Target: IPv4

        // 3. Send request to kernel
        send(sock, &req, req.nh.nlmsg_len, 0);

        // 4. Receive raw binary routing structs into memory buffer
        char buf[8192];
        int len = recv(sock, buf, sizeof(buf), 0);

        // Next: Loop through 'buf' using NLMSG_OK() and RTA_DATA() macros 
        // to extract destination IPs, gateways, and subnet masks.

        close(sock);
        return len;
    }
}
EOF

#Compile the C code into a binary
gcc "$BUILD_DIR/Netlink" -o "$BUILD_DIR/Net" || exit 1

"$BUILD_DIR/Netlink"