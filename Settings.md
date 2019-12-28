# goGPS Settings

The settings for running a project in goGPS are completely stored in a unique text file (.ini).
This is fully mapped to an object instance of a class Main_Settings and always automatically exported with all the comments necessary to understand the meaning of the parameters.
The .ini file can be edited using a normal text editor and passed to goGPS to run automatically.
You can also modify 99% of the settings using the goGPS Edit GUI that will be automatically loaded on goGPS start, the remaining 1% of the settings can be found together with the plain text ini file in the Advanced TAB of the interface.

![goGPS Advanced Tab](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Advanced.png)

In the following sections, it is possible to find a description of all the elements present in the current goGPS Edit Settings Interface and the corresponding parameter present in the setting file.

## Index of content

The goGPS Edit interface is structured with a Menu, a Main SideBar, a list of Tabs and a bar in the bottom:

1. [Menu](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#menu)
2. [Sidebar](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#sidebar)
3. [Tabs](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tabs)
   1. [Tab Advanced](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-advanced)
   2. [Tab Resources](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-resources)
   3. [Tab Commands](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-commands)
   4. [Tab Data Sources](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-data-sources)
   5. [Tab Receiver Info](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-receiver-info)
   6. [Tab Pre-Pprocessing](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-pre-processing)
   7. [Tab Processing](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-processing)
   8. [Tab Athmosphere](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#tab-athmosphere)
3. [Bottom bar](https://github.com/goGPS-Project/goGPS_MATLAB/wiki/Settings#bottom_bar)

Note: In the main window flags on the left of file or directory paths indicate if the file/directory exists or if it is missing

## Menu

The goGPS menu allows performing simple operations and opening tools or other windows. It is still under development and will be expanded in the future. 

At the moment it allows to do the following operations:
* **goGPS**
   - **About** open the about window
* **Options** contains a set of combo modifier of all the settings to perform basic processing
   - **Set for PPP troposphere estimation**
   - **Set for NET solution (short baselines - ignore ionosphere - ignore troposphere)**
   - **Set for NET solution (medium baselines < 20km - ignore ionosphere)**
   - **Set for NET solution (long baselines - iono-free)**
* **Project**
   - **New** open a window to create a new project. The automatic procedure will guide the user to generate a project folder with its main structure and a new generic settings file.
   - **Load** load a .ini config file
   - **Save** save the current configuration on the current .ini file, the current file is displayed in the bar at the bottom of the interface.
   - **Save As** save the current configuration at the given location

## Sidebar

On the left side of goGPS Edit Interface, there is a side-bar containing basic information about the data that will be available for processing. 

A section dedicated to the processing *sessions* is located at the top, it contains:
* a **Check** button to update the Session limits in the case they are not automatically updated
* **First** and **Last epoch** to be processed
* **Duration** (length) of each single session 
* **Buffer** dimension in seconds of the data intervals to be used in addition to one of the sessions. (e.g. with a session of 86400 seconds - one day - and buffers of 10800 seconds - 3 hours - a total of 30 hours of data will be processed for each session, each session will overlap with the next, thus allowing a smoother estimation of tropospheric parameters and a better arc ambiguity estimation)

A section dedicated to the **receiver list** is at the bottom of the sidebar. There you can find 3 buttons:

1. **Check** to refresh the list of receivers when is not automatically updated
2. **Plot** to generate a plot showing the period covered by each RINEX file that will be used for the project
3. **Trackings** to generate a table displaying all the code observation types tracked (works best on RINEX 3 files this tool is still experimental)

Below there is a list of all the stations of the project. For each station, two columns are reporting how many requested files are present or missing (e.g. in the processing of 1 month of daily files some of the RINEX could be missing)

## Tabs
At the right of the sidebar, some tabs are containing the various global settings that can be defined

### Tab Advanced
This tab is used to change all the settings including the hidden ones.
![goGPS Advanced Tab](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Advanced.png)
In the **editor** a copy of the current ini config file is present and it can be modified directly. Two **buttons** are used to refresh the UI when the ini file is changed.

**Communication dir** is the directory used by goGPS parallelism to communicate with the slave processors. This must be seen by all the Slave processes and the Master (a.k.a. the MATLAB process running the full goGPS)

### Tab Resources
The Resource tab contains all the settings defining the kind of orbits that need to be used, and the location of all the downloadable resources. Note that goGPS will always try to download the needed resources by itself, these will be automatically saved into the specified folders.
![goGPS Resources](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Resources.png)
In this tab many commands and fields are present, the first information that can be seen here is the location of the resources .ini file that can be found at the top of the tab. This **resource file** contains all the information needed to find and download a goGPS resource (e.g. orbits, clock errors, Vienna Mapping Functions). Generally, this file must never be changed, a more detailed guide on about file will be added to this wiki.

List of commands / fields
* **"Allow automatic download [...]"** - this command is a flag, if enabled it allows goGPS to search for the resources it needs online (always recommended)
* **Center** pop-up list -  this control allow the select the kind of resources/provider to be used, the main centers are already available in goGPS: IGS, EMR, ESOC, JAXA, CODE, ... at the left of the command, the list of supported constellations is reported for the active choice. E.g. selecting JAXA the supported constellations are "GRJ", each letter represents a constellation:
   - G GPS (US)
   - R GLONASS (Russia)
   - E Galileo (EU)
   - J QZSS (Japan)
   - C Beidou (China)
   - I IRNSS (India)
* **"Center orbit type preference"** - contains a set of flags to specify the kind of orbit to be used. If more choices are selected the leftmost resource is the primary choice, when a type of resource (e.g. final orbits) is not present (even on a remote server) the next best solution is the one that will be used (e.g. rapid orbits)
* **"Center iono type preference"** - similarly to the orbits different types of ionospheric models are available with descending quality from left to right
* **"Resource tree inspector"** - this field cannot be modified, it just shows the remote location of all the resources that are required. All the information it displays are built on run-time from the remote_resource.ini file
* **"Reset all resources path"** - this button comes in handy when importing a project from another computer, in the settings file the location of the resources may be expressed as a full path and it might be no longer existing in the importing computer. Pressing this button all the resources paths will be reset to their default values. The green/red flags shown in this tab are useful to understand if a file/folder is missing.
* **"Antenna (ATX) filename"** - here the user has to set the path that points to the antenna file (usually the last IGS file available). This file contains information about Phase Center Offsets (PCOs) and Phase Center Variations (PCVs) of the antennas of the satellites and of the receivers. It is a mandatory file, without it, the error in computing a solution can be extremely high. When the antenna for a certain receiver is not found with the proper radome the "NONE" radome is used instead. If no information about a frequency is found the data corresponding to the closest frequency will be used. If no information about a constellation is found the data corresponding to GPS with the closest frequency will be used. **Note:** additional antenna files (in ANTEX format) with custom values can be passed to goGPS, to load them they must be saved into a folder contained in the home of the project you are running, this folder is `<prj_home>/station/ATX/custom/`, the file can have any name but its extension must be `.ATX`.
* **"Geoid local path"** - in this line the user has to set the location of the geoid grid file (in MATLAB .mat format) used to compute orthometric heights, note that passing a grid of a quasigeoid in here will lead to use normal heights. For 99.9% of the processing, the included goGPS grid of EGM2008 is more than enough; when a point does not fall on the exact knot of the grid a bilinear (or cubic) interpolation is performed.
* **"CRX path"** - this is the path to the folder containing CRX files (satellite problem file), these are automatically downloaded from the CODE ftp, they contain useful information on the status of the satellites (maneuvers, outage, and other unusual behaviors).
*



### Tab Commands
![goGPS Commands](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_MainWindow.png)
### Tab Data Sources
![goGPS Data Sources](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_DataSource.png)
### Tab Receiver Info
![goGPS Receiver Info](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_RecInfo.png)
### Tab Pre-Processing
![goGPS Pre-Processing](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_PrePro.png)
### Tab Processing
![goGPS Processing](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Processing.png)
### Tab Athmosphere
![goGPS Athmosphere](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Atmosphere.png)

## Bottom Bar
