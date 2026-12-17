# Cascading List

## Introduction

This codelab introduces how to implement cascading between navigation and content based on the **List** component. 

## Preview
![](screenshots/device/TwoLevelLink.en.gif)

## Project Directory

```
├──entry/src/main/ets                // Code area
│  ├──common
│  │  └──constants
│  │     └──Constants.ets            // Constants
│  ├──entryability
│  │  └──EntryAbility.ets            // Application entry
│  ├──pages
│  │  └──IndexPage.ets               // Entry file of the cascading list page
│  ├──view
│  │  ├──ClassityItem.ets            // Course classification component
│  │  └──CourseItem.ets              // Course information component
│  └──viewmodel                          
│     ├──ClassifyModel.ets           // Navigation model
│     ├──ClassifyViewModel.ets       // Navigation ViewModel
│     ├──CourseModel.ets             // Course model
│     └──LinkDataModel.ets           // Data source model
└──entry/src/main/resources          // Resource files
```

## How to Use

1. Open the app and scroll the navigation bar on the left to find the desired content on the right.
2. Open the app and scroll the content on the right to switch to the corresponding navigation item on the left.

## How to Implement

Implement a secondary linkage effect between navigation and content based on the List component.

## Concepts

- List: a component that provides a series of list items with the same width. It supports presentations of the same type of data in a multiple and coherent row style, for example, images or text.

- ListItemGroup: a component that is used to display a group of list items. This component must be used in conjunction with the **List** component, and they have the same width by default.

## Permissions

N/A

## Constraints

1. The sample is only supported on Huawei phones with standard systems.
2. HarmonyOS: HarmonyOS 5.0.5 Release or later.
3. DevEco Studio: DevEco Studio 6.0.2 Release or later.
4. HarmonyOS SDK: HarmonyOS 6.0.2 Release SDK or later.
