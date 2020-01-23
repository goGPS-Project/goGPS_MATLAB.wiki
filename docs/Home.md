# goGPS 1.0 Open Edition

![goGPS](https://github.com/goGPS-Project/goGPS_graphics/blob/master/logo/PNGs/goGPS_logo_128.png?raw=true)

_Welcome to the goGPS wiki pages, here we will try to write useful information for users and developers._

**goGPS** is a software created for processing GNSS raw data. It was originally written specifically to work with GPS single-frequency low-cost receivers but now it can fully exploit **multi-constellation**, **multi-frequency**, **multi-tracking** observations. goGPS implements multiple algorithms to analyze the data, and at the moment these include two main Least Squares (LS) engines: one working on combination of observables (e.g. iono-free observations) and one able to use all the frequencies and trackings logged without performing any combinations (ionospheric delay are parameters of the normal equations).
The **combined and uncombined engines** can both compute Precise Point Positioning (PPP) solutions and Network adjustments (NET).

**Note:** At the moment the software is focused on the processing of permanent stations (geodetic or low-cost) but it does not yet include the possibility to analyze moving receivers.

## Index of contents

1. [Introduction](./Introduction)
      * [A bit of history](./Introduction#a-bit-of-history)
      * [About](./Introduction#about)
2. [Installation](./Installation)
      * [Requirements](./Installation#requirements)
      * [Install procedure](./Installation#installation)
      * [goGPS directories](./Installation#directories-of-gogps)
      * [Execution](./Installation#execution) 
3. [Settings](./Settings)
      * [Index of contents](./Settings#index-of-contents)
      * [Menu](./Settings#menu)
      * [Sidebar](./Settings#sidebar)
      * [Tabs](./Settings#tabs)
         * [Advanced](./Settings#tab-advanced)
         * [Resources](./Settings#tab-resources)
         * [Commands](./Settings#tab-commands)
         * [Data Sources](./Settings#tab-data-sources)
         * [Receiver Info](./Settings#tab-receiver-info)
         * [Pre-Processing](./Settings#tab-pre-processing)
         * [Processing](./Settings#tab-processing)
         * [Regularization](./Settings#tab-regularization)
         * [Atmosphere](./Settings#tab-atmosphere)
      * [Bottom Bar](./Settings#tab-bottom-bar)
4. [Command language](./Command-language)
      * [Index of contents](./Command-language#index-of-contents)
      * [Receiver data organization](./Command-language#receiver-data-organization)
      * [Minimal script](./Command-language#minimal-script)
         * [PUSHOUT](./Command-language#pushout)
      * [How to select sessions](./Command-language#how-to-select-sessions)
      * [How to select receivers](./Command-language#how-to-select-receivers)
      * [Main commands](./Command-language#main-commands)
         * [LOAD](./Command-language#load)
         * [PREPRO](./Command-language#prepro)
         * [PPP](./Command-language#ppp)
         * [NET](./Command-language#net)
      * [Looping on receivers](./Command-language#looping-on-receivers)
      * [Parallel execution](./Command-language#parallel-execution)
         * [PINIT](./Command-language#pinit)
         * [PKILL](./Command-language#pkill)
         * [PAR](./Command-language#par)
      * [Plots and export](./Command-language#plots-and-export)
         * [SHOW](./Command-language#show)
         * [EXPORT](./Command-language#export)
      * [Validation](./Command-language#validation)
         * [VALIDATE](./Command-language#validate)
      * [Ionospheric interpolation](./Command-language#ionospheric-interpolation)
         * [SEID](./Command-language#seid)
         * [SID](./Command-language#sid)
         * [REMIONO](./Command-language#remiono)
      * [Multipath management](./Command-language#multipath-management)
         * [MPTEST](./Command-language#mptest)
      * [Other Commands](./Command-language#other-commands)
         * [RENAME](./Command-language#rename)
         * [EMPTY](./Command-language#empty)
         * [EMPTYWORK](./Command-language#emptywork)
         * [EMPTYOUT](./Command-language#emptyout)
         * [AZEL](./Command-language#azel)
         * [BASICPP](./Command-language#basicpp)
         * [CODEPP](./Command-language#codepp)
         * [OUTDET](./Command-language#outdet)
         * [FIXPOS](./Command-language#fixpos)
         * [KEEP](./Command-language#keep)
         * [SYNC](./Command-language#sync)
         * [REMSAT](./Command-language#remsat)
         * [REMOBS](./Command-language#remobs)
         * [REMTMP](./Command-language#remtmp)
1. **[How to create a new project](./How-to-create-a-new-project)**

### Coding goGPS
For a bit old presentation on the goGPS coding have a look at this presentation:
[Coding goGPS](https://github.com/goGPS-Project/goGPS_MATLAB/blob/goGPS_1.0_beta/docs/coding%20goGPS.pdf)
