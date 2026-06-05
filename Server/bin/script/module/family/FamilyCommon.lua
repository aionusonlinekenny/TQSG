function getAllyName(familyUuid)
    if not familyUuid then
        return ""
    end
    local ally = FamilyManager.getAlly(familyUuid)
    if not ally then
        return ""
    end
    return ally.familyName
end
