# mmWave-V2I-2DRBP

MATLAB simulator for resource allocation in a millimeter-wave vehicle-to-infrastructure (V2I) network. Vehicles move along street routes. At each step, the vehicles with a line-of-sight link to the base station each get a resource block request, and the requests are packed into a two-dimensional time-frequency grid with a Guillotine rectangle packer. The result is the trim loss, the share of the grid left unused.

For Linux or macOS without MATLAB, use the Python version: [mmwave-v2i-sim](https://github.com/linux-ram/mmwave-v2i-sim).

![Example packing of resource blocks](example-pack.png)

## Requirements

- MATLAB. No toolboxes are needed.
- The packer. On Windows, `2DRBP.exe` is included. On Linux or macOS, build it from the sources in `packer/`:

```sh
g++ -std=c++11 -O2 packer/2DRBP.cpp packer/GuillotineBinPack.cpp packer/Rect.cpp -o 2DRBP
```

## Running

From the repository folder in MATLAB:

```matlab
vehicleBinPackSimulation
```

The script runs 5 trials each for 1, 2, 5, 10 and 50 vehicles. It shows the map with the vehicles and beams, the packing at each step, and ends with a plot of mean trim loss against the number of vehicles. It saves the per-trial means to `plotVar.mat`.

`animationMmWaveV2I` animates 5 vehicles and their beams.

To check the packer on its own (on Linux or macOS, use `!./2DRBP`):

```matlab
!2DRBP 70 80 30 20 50 20 10 60 40 20 30 50 20 30
```

The packer prints one line per rectangle with its position and size (`x y w h`), or `-1 -1 -1 -1` if the rectangle did not fit.

## Results

Mean trim loss over 5 trials, from `plotVar.mat`:

```text
vehicles    1      2      5      10     50
trim loss   0.746  0.720  0.521  0.460  0.265
```

With more vehicles, less of the grid is wasted. Values change slightly between runs because the simulation is random.

## Files

- `vehicleBinPackSimulation.m`: main simulation script
- `animationMmWaveV2I.m`: animation of vehicles and beams
- `loadVehRouteData.m`: loads the 10 routes and builds up to 50 by flipping and shifting them
- `vehicularRoutes.mat`: the 10 vehicle routes and the base station position
- `generateRSB.m`: size of each resource block request
- `determinePacking.m`: calls the packer and computes trim loss
- `visualizePacking.m`: draws the packed grid
- `plotArc.m`: draws a beam as a pie wedge (by Matt Fig, modified by Ram Subramanian)
- `2DRBP.exe`: Guillotine packer for Windows
- `packer/`: source of the packer for Linux and macOS
- `tests/test_generate_rsb.m`: MATLAB tests (`runtests('tests')`)

The routes follow a grid street layout similar to Manhattan, because no 3D city model was used.

## Citation

R. Subramanian, "A Resource Allocation Scheme for Multi-User MmWave Vehicle-to-Infrastructure Communication," accepted for publication in the Future Technologies Conference (FTC) 2018, Vancouver, BC, Canada. 13-14 Nov. 2018.

## Acknowledgement

This work is supported by Cisco Systems, Inc.

The packer uses the RectangleBinPack library by Jukka Jylanki (https://github.com/juj/RectangleBinPack), released to the public domain.

## License

MIT. See [LICENSE](LICENSE).
