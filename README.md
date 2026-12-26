# mmWave-V2I-2DRBP

MATLAB code that allocates resources in a millimeter-wave vehicle-to-infrastructure (V2I) network. Vehicles move along street routes around a base station. At each step, every vehicle with a line-of-sight link to the base station requests a resource block, a rectangle in time and frequency. The requests are packed into the base station's resource grid, 1 s by 1 GHz, with a Guillotine rectangle packer (2D rectangle bin packing, 2DRBP). The result is the trim loss, the share of the grid left unused.

This is the code for my FTC 2018 paper, "A Resource Allocation Scheme for Multi-User MmWave Vehicle-to-Infrastructure Communication."

For Linux or macOS without MATLAB, use the Python version: [mmwave-v2i-sim](https://github.com/linux-ram/mmwave-v2i-sim).

![Animation of 10 vehicles moving on a street map. Vehicles with line of sight to the base station are filled circles joined to it by a line, and blocked vehicles are open circles. Below, the resource blocks requested by the line-of-sight vehicles are packed into a grid of 1 s by 1 GHz, and each packed block is labeled with its vehicle number.](mmwave2drbp_demo.gif)

Figure 1: Ten vehicles over 119 steps, from the first trial of the simulation. On the map, a filled circle and a line to the base station mark a vehicle with line of sight, and an open circle marks a blocked vehicle. Below, the resource blocks requested by the line-of-sight vehicles are packed into the grid. Each packed block has the color and number of the vehicle that requested it. At each step, 5 to 7 vehicles have line of sight, and 1 to 6 of their requests fit in the grid.

![Plot of mean trim loss against the number of vehicles, on a log scale. The mean falls from 0.743 with 1 vehicle to 0.718 with 2, 0.523 with 5, 0.450 with 10, and 0.261 with 50.](trim_loss.png)

Figure 2: Mean trim loss over 5 trials for 1, 2, 5, 10, and 50 vehicles. Open circles are single trials, and the bars show one standard deviation. With more vehicles, more requests compete for the grid, more of it gets filled, and the trim loss falls from 0.743 to 0.261.

## Run it

You need MATLAB. No toolboxes are needed.

You also need the packer. On Windows, `2DRBP.exe` is included. On Linux or macOS, build it from the sources in `packer/`:

```sh
g++ -std=c++11 -O2 packer/2DRBP.cpp packer/GuillotineBinPack.cpp packer/Rect.cpp -o 2DRBP
```

From the repository folder in MATLAB:

```matlab
vehicleBinPackSimulation
```

The script runs 5 trials each for 1, 2, 5, 10 and 50 vehicles. It shows the map with the vehicles and their links, the packing at each step, and ends with a plot of mean trim loss against the number of vehicles. It saves the per-trial means to `plotVar.mat`.

`animationMmWaveV2I` animates 5 vehicles and their beams.

To check the packer on its own (on Linux or macOS, use `!./2DRBP`):

```matlab
!2DRBP 70 80 30 20 50 20 10 60 40 20 30 50 20 30
```

The packer prints one line per rectangle with its position and size (`x y w h`), or `-1 -1 -1 -1` if the rectangle did not fit.

## Results

Mean trim loss over 5 trials, from the run shown in Figure 2:

```text
vehicles    1      2      5      10     50
trim loss   0.743  0.718  0.523  0.450  0.261
```

Values change slightly between runs because the requests are random.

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
