// Command-line driver for 2DRBP, the Guillotine rectangle packer used by
// determinePacking.m.
//
// Usage: 2DRBP <bin_w> <bin_h> <w1> <h1> <w2> <h2> ...
// Output: one line per input rectangle, "x y w h", in input order.
//         A rectangle that could not be placed is printed as "-1 -1 -1 -1".
// This matches the output of the Windows program 2DRBP.exe in this repository.
//
// The packing comes from Jukka Jylanki's RectangleBinPack library
// (https://github.com/juj/RectangleBinPack), released to the public domain.

#include <cstdio>
#include <cstdlib>

#include "GuillotineBinPack.h"

int main(int argc, char** argv) {
    if (argc < 3) {
        fprintf(stderr, "Usage: 2DRBP <bin_w> <bin_h> <w1> <h1> [<w2> <h2> ...]\n");
        return 1;
    }
    int binWidth = atoi(argv[1]);
    int binHeight = atoi(argv[2]);
    rbp::GuillotineBinPack pack(binWidth, binHeight);
    for (int i = 3; i + 1 < argc; i += 2) {
        rbp::Rect r = pack.Insert(
            atoi(argv[i]),
            atoi(argv[i + 1]),
            false,
            rbp::GuillotineBinPack::RectBestShortSideFit,
            rbp::GuillotineBinPack::SplitShorterLeftoverAxis);
        if (r.width == 0 || r.height == 0) {
            printf("-1 -1 -1 -1\r\n");
        } else {
            printf("%d %d %d %d\r\n", r.x, r.y, r.width, r.height);
        }
    }
    return 0;
}
