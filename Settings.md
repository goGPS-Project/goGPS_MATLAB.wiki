# goGPS Settings

The settings for running a project in goGPS are completely stored in a unique text file (.ini).
This is fully mapped to an object instance of a class Main_Settings and always automatically exported with all the comments necessary to understand the meaning of the parameters.
The .ini file can be edited using a normal text editor and passed to goGPS to run in an automatic way.
You can also modify 99% of the settings using the goGPS Edit GUI that will be automatically loaded on goGPS start, the remaining 1% of the settings can be found together with the plain text ini file in the Advanced TAB of the interface.

![goGPS Advanced Tab](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Advanced.png)

In the following sections, it is possible to find a description of all the elements present in the current goGPS Edit Settings Interface and the corresponding parameter present in the setting file.

## Index of content

The goGPS Edit interface is structured with a Menu, a Main SideBar and a list of Tabs:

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

A section dedicated to the processing Sessions recap is located at the top, it contains:
* a **Check** button to update the Session limits in the case they are not automatically updated
* **First** and **Last epoch** to be processed
* **Duration** (length) of each single session 
* **Buffer** dimension in seconds of the data intervals to be used in addition to the one of the session. (e.g. with a session of 86400 seconds - one day - and buffers of 10800 seconds - 3 hours - a total of 30 hours of data will be processed for each session, each session will overlap with the next, thus allowing a smoother estimation of tropospheric parameters and a better arc ambiguity estimation)

A section dedicated to the Receiver List is at the bottom of the sidebar.

## Tabs

### Tab Advanced
![goGPS Advanced Tab](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Advanced.png)
### Tab Resources
![goGPS Resources](https://github.com/goGPS-Project/goGPS_graphics/blob/master/user_manual/goGPS_Resources.png)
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
