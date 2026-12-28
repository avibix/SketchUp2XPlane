#
# X-Plane 12 helpers
#

module Marginal
  module SU2XPlane

    # Set or clear a model-level X-Plane 12 attribute.
    def self.XPlaneXP12ToggleNoShadow
      model = Sketchup.active_model
      current = model.get_attribute(ATTR_DICT, ATTR_XP12_NO_SHADOW_NAME, false)
      model.start_operation('XP12 No Shadow', true)
      model.set_attribute(ATTR_DICT, ATTR_XP12_NO_SHADOW_NAME, !current)
      model.commit_operation
    end

    # Configure the XP12 baseline luminance for the object's LIT texture.
    def self.XPlaneXP12SetLuminance
      model = Sketchup.active_model
      current = model.get_attribute(ATTR_DICT, ATTR_XP12_LUMINANCE_NAME, '')
      value = UI.inputbox(['Luminance (nits):'], [current.to_s], 'X-Plane 12')
      return if !value

      luminance = value[0].to_s.tr(',', '.').to_f
      if luminance <= 0.0
        UI.messagebox('Luminance must be greater than zero.', MB_OK, 'X-Plane 12')
        return
      end

      model.start_operation('XP12 Luminance', true)
      model.set_attribute(ATTR_DICT, ATTR_XP12_LUMINANCE_NAME, luminance)
      model.commit_operation
    end

    # Configure the scenery library wet/dry selector.
    def self.XPlaneXP12SetTerrainRequirement
      model = Sketchup.active_model
      current = model.get_attribute(ATTR_DICT, ATTR_XP12_TERRAIN_REQUIREMENT_NAME, 'none')
      value = UI.inputbox(['Terrain requirement (none, wet, dry):'], [current.to_s], 'X-Plane 12 Scenery')
      return if !value

      requirement = value[0].to_s.strip.downcase
      if !['none', 'wet', 'dry'].include?(requirement)
        UI.messagebox('Use none, wet or dry.', MB_OK, 'X-Plane 12 Scenery')
        return
      end

      model.start_operation('XP12 Terrain Requirement', true)
      model.set_attribute(ATTR_DICT, ATTR_XP12_TERRAIN_REQUIREMENT_NAME, requirement)
      model.commit_operation
    end

  end
end
