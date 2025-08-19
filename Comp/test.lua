--[[
================================================================================
Script Name: test.lua
Author: Tyler
Created: May 11, 2025
Last Modified: May 15, 2025

Description:
A testing script for utility functions and DaVinci Resolve API features.
This script demonstrates how to create a new timeline and set up initial
elements such as tracks and markers.
================================================================================
--]]

-- Import utility functions
local utils = dofile(app:MapPath("Scripts:\\Utility\\utils.lua"))

--[[
  Creates a new timeline with default settings.
  Sets up basic video and audio tracks and adds initial markers for a sports event.
  
  @param timelineName string - The name for the new timeline
  @param frameRate number - Optional frame rate (default: 29.97)
  @param resolution table - Optional resolution {width, height} (default: 1920x1080)
  @return timeline - The newly created timeline, or nil if creation failed
]]
local function CreateSportsTimeline(timelineName, frameRate, resolution)
    print("[INFO] Creating new timeline: " .. timelineName)
    
    -- Default values
    frameRate = frameRate or 29.97
    resolution = resolution or {1920, 1080}
    
    -- Get Resolve objects
    local pm = resolve:GetProjectManager()
    if not pm then
        print("[ERROR] Failed to get Project Manager")
        return nil
    end
    
    local project = pm:GetCurrentProject()
    if not project then
        print("[ERROR] No project is currently open")
        return nil
    end
    
    -- Create timeline with specified settings
    local timeline = project:GetMediaPool():CreateEmptyTimeline(timelineName)
    if not timeline then
        print("[ERROR] Failed to create timeline")
        return nil
    end
    
    -- Configure timeline settings
    project:SetSetting("timelineFrameRate", tostring(frameRate))
    project:SetSetting("timelineResolutionWidth", tostring(resolution[1]))
    project:SetSetting("timelineResolutionHeight", tostring(resolution[2]))
    
    -- Add additional video and audio tracks
    -- By default, timeline has 1 video and 1 audio track
    timeline:AddTrack("video") -- Add second video track for drone footage
    timeline:AddTrack("video") -- Add third video track for scorebug
    timeline:AddTrack("video") -- Add fourth video track for intro
    
    print("[INFO] Timeline created with " .. timeline:GetTrackCount("video") .. " video tracks and " .. 
          timeline:GetTrackCount("audio") .. " audio tracks")
    
    if not timeline:SetStartTimecode("00:00:00:00") then  -- Set start timecode to 0
        print("[ERROR] Failed to set start timecode")
        return nil
    end
    
    if not bmd then
        print("[ERROR] Could not find bmd module.")
        return nil
    end

    local comp = utils:ensureFusionComposition()
    if not comp then
        print("[ERROR] Failed to get or create Fusion composition.")
        return nil
    end

    -- Add the MLS Scorebug macro to the Fusion composition
    comp:Paste(bmd.readfile(comp:MapPath("Macros:/MLS Scorebug.setting")))

    return timeline
end

--[[
  Main function to test creating a new timeline
]]
local function Main()
    print("[SECTION] CREATING NEW TIMELINE TEST")
    
    -- Create a new timeline with default settings
    local timelineName = "Test Sports Game - " .. os.date("%Y-%m-%d")
    local newTimeline = CreateSportsTimeline(timelineName)
    
    if newTimeline then
        print("[SUCCESS] New timeline created successfully: " .. timelineName)
        return true
    else
        print("[ERROR] Failed to create new timeline")
        return false
    end
end

-- Execute main function
return Main()

