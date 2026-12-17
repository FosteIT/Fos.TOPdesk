# Operations and their cmdlets

582 of 588 operations have a cmdlet. Statuses: Covered (a cmdlet sends it), SameByAnotherKey and OtherSpecFile (a cmdlet sends its twin), Excluded (include/exclude), VerbNotWanted (the source's verbs), Missing (no cmdlet).

- Covered: 535
- SameByAnotherKey: 47
- OtherSpecFile: 0
- Excluded: 6
- VerbNotWanted: 0
- Missing: 0

## access-roles.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/reporting/1.0.0/roles` | Covered | Get-FosTOPdeskReportingRole |  |
| GET | `/roleConfigurations` | Covered | Get-FosTOPdeskRoleConfiguration |  |
| GET | `/roleConfigurations/{id}` | Covered | Get-FosTOPdeskRoleConfiguration |  |
| GET | `/roles` | Covered | Get-FosTOPdeskRole |  |
| GET | `/roles/{id}` | Covered | Get-FosTOPdeskRole |  |

## assets.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/assetLinks` | Covered | Get-FosTOPdeskAssetLink |  |
| POST | `/assetLinks` | Covered | New-FosTOPdeskAssetLink |  |
| GET | `/assetLinks/possibleRelations` | Covered | Get-FosTOPdeskAssetLinkPossibleRelation |  |
| DELETE | `/assetLinks/{relationId}` | Covered | Remove-FosTOPdeskAssetLink |  |
| GET | `/assetStatuses` | Covered | Get-FosTOPdeskAssetStatus |  |
| GET | `/assets` | Covered | Get-FosTOPdeskAsset |  |
| POST | `/assets` | Covered | New-FosTOPdeskAsset |  |
| PUT | `/assets/assignments` | Covered | Set-FosTOPdeskAssetAssignment |  |
| GET | `/assets/blank` | Covered | Get-FosTOPdeskAssetBlank |  |
| POST | `/assets/delete` | Covered | Remove-FosTOPdeskAsset |  |
| POST | `/assets/deleteGridFieldAsset` | Covered | Remove-FosTOPdeskAssetGridFieldAsset |  |
| POST | `/assets/filter` | Covered | Search-FosTOPdeskAsset |  |
| GET | `/assets/getGridFieldValues` | Covered | Get-FosTOPdeskAssetGetGridFieldValue |  |
| GET | `/assets/gridFieldAsset` | Covered | Get-FosTOPdeskAssetGridFieldAsset |  |
| POST | `/assets/gridFieldAsset` | Covered | Set-FosTOPdeskAssetGridFieldAsset |  |
| POST | `/assets/linkedKnowledgeItem` | Covered | New-FosTOPdeskAssetLinkedKnowledgeItem |  |
| POST | `/assets/linkedService` | Covered | New-FosTOPdeskAssetLinkedService |  |
| POST | `/assets/linkedTask` | Covered | New-FosTOPdeskAssetLinkedTask |  |
| GET | `/assets/templateId/{templateId}` | Covered | Get-FosTOPdeskAssetTemplateAsset |  |
| POST | `/assets/templateId/{templateId}` | Covered | New-FosTOPdeskAssetTemplateAsset |  |
| PATCH | `/assets/templateId/{templateId}/{assetId}` | Covered | Set-FosTOPdeskAssetTemplateAsset |  |
| POST | `/assets/templateId/{templateId}/{assetId}/archive` | Covered | Invoke-FosTOPdeskAssetTemplateAssetArchive |  |
| PUT | `/assets/templateId/{templateId}/{assetId}/assignment/branches` | Covered | Set-FosTOPdeskAssetAssignmentBranch |  |
| PUT | `/assets/templateId/{templateId}/{assetId}/assignment/locations` | Covered | Set-FosTOPdeskAssetAssignmentLocation |  |
| PUT | `/assets/templateId/{templateId}/{assetId}/assignment/personGroups` | Covered | Set-FosTOPdeskAssetAssignmentPersonGroup |  |
| PUT | `/assets/templateId/{templateId}/{assetId}/assignment/persons` | Covered | Set-FosTOPdeskAssetAssignmentPerson |  |
| POST | `/assets/unlink/{type}/{targetId}` | Covered | Remove-FosTOPdeskAssetUnlink |  |
| GET | `/assets/{assetId}` | Covered | Get-FosTOPdeskAsset |  |
| POST | `/assets/{assetId}` | Covered | Set-FosTOPdeskAsset |  |
| GET | `/assets/{assetId}/actions` | Covered | Get-FosTOPdeskAssetAction |  |
| POST | `/assets/{assetId}/archive` | Covered | Invoke-FosTOPdeskAssetArchive |  |
| GET | `/assets/{assetId}/assignments` | Covered | Get-FosTOPdeskAssetAssignment |  |
| PUT | `/assets/{assetId}/assignments` | Covered | Update-FosTOPdeskAssetAssignment |  |
| DELETE | `/assets/{assetId}/assignments/{linkId}` | Covered | Remove-FosTOPdeskAssetAssignment |  |
| POST | `/assets/{assetId}/copy` | Covered | Copy-FosTOPdeskAsset |  |
| GET | `/assets/{assetId}/history/currentItems` | Covered | Get-FosTOPdeskAssetHistoryCurrentItem |  |
| GET | `/assets/{assetId}/history/pastItems` | Covered | Get-FosTOPdeskAssetHistoryPastItem |  |
| POST | `/assets/{assetId}/unarchive` | Covered | Invoke-FosTOPdeskAssetUnarchive |  |
| GET | `/capabilities` | Covered | Get-FosTOPdeskCapability |  |
| POST | `/capabilities` | Covered | New-FosTOPdeskCapability |  |
| DELETE | `/capabilities/{capabilityId}` | Covered | Remove-FosTOPdeskCapability |  |
| GET | `/capabilities/{capabilityId}` | Covered | Get-FosTOPdeskCapability |  |
| POST | `/capabilities/{capabilityId}` | Covered | Set-FosTOPdeskCapability |  |
| POST | `/capabilities/{capabilityId}/archive` | Covered | Invoke-FosTOPdeskCapabilityArchive |  |
| POST | `/capabilities/{capabilityId}/unarchive` | Covered | Invoke-FosTOPdeskCapabilityUnarchive |  |
| GET | `/cardTypes` | Covered | Get-FosTOPdeskCardType |  |
| GET | `/dropdowns/{dropdownId}` | Covered | Get-FosTOPdeskDropdown |  |
| POST | `/dropdowns/{dropdownId}` | Covered | Search-FosTOPdeskDropdown |  |
| GET | `/fields` | Covered | Get-FosTOPdeskField |  |
| DELETE | `/fields/{fieldId}` | Covered | Remove-FosTOPdeskField |  |
| GET | `/fields/{fieldId}` | Covered | Get-FosTOPdeskField |  |
| GET | `/import/assets` | Covered | Get-FosTOPdeskImportAsset |  |
| PUT | `/import/assets/{assetId}/links/child` | Covered | Set-FosTOPdeskAssetLinkChild |  |
| PUT | `/import/assets/{assetId}/links/incoming/{linkTypeId}` | Covered | Set-FosTOPdeskAssetLinkIncoming |  |
| PUT | `/import/assets/{assetId}/links/outgoing/{linkTypeId}` | Covered | Set-FosTOPdeskAssetLinkOutgoing |  |
| PUT | `/import/assets/{assetId}/links/parent` | Covered | Set-FosTOPdeskAssetLinkParent |  |
| GET | `/stockQuantities` | Covered | Get-FosTOPdeskStockQuantity |  |
| POST | `/stockQuantities` | Covered | New-FosTOPdeskStockQuantity |  |
| DELETE | `/stockQuantities/{id}` | Covered | Remove-FosTOPdeskStockQuantity |  |
| PUT | `/stockQuantities/{id}` | Covered | Set-FosTOPdeskStockQuantity |  |
| GET | `/stockTotals` | Covered | Get-FosTOPdeskStockTotal |  |
| GET | `/templates` | Covered | Get-FosTOPdeskTemplate |  |
| GET | `/uploads` | Covered | Get-FosTOPdeskUpload |  |
| POST | `/uploads` | Covered | New-FosTOPdeskUpload |  |
| DELETE | `/uploads/{uploadId}` | Covered | Remove-FosTOPdeskUpload |  |

## change.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/applicableActivityTemplates` | Covered | Get-FosTOPdeskApplicableActivityTemplate |  |
| GET | `/applicableChangeTemplates` | Covered | Get-FosTOPdeskApplicableChangeTemplate |  |
| GET | `/changeActivityRejectionReasons` | Covered | Get-FosTOPdeskChangeActivityRejectionReason |  |
| GET | `/changeCalendar` | Covered | Get-FosTOPdeskChangeCalendar |  |
| GET | `/changeCalendar/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskChangeCalendarAttachment |  |
| GET | `/changeCalendar/{id}` | Covered | Get-FosTOPdeskChangeCalendar |  |
| GET | `/changeCalendar/{id}/progresstrail` | Covered | Get-FosTOPdeskChangeCalendarProgresstrail |  |
| GET | `/changeCalendar/{id}/requests` | Covered | Get-FosTOPdeskChangeCalendarRequest |  |
| GET | `/changeRejectionReasons` | Covered | Get-FosTOPdeskChangeRejectionReason |  |
| GET | `/changes/activityStatuses` | Covered | Get-FosTOPdeskChangeActivityStatus |  |
| GET | `/changes/benefits` | Covered | Get-FosTOPdeskChangeBenefit |  |
| GET | `/changes/changeStatuses` | Covered | Get-FosTOPdeskChangeStatus |  |
| GET | `/changes/impacts` | Covered | Get-FosTOPdeskChangeImpact |  |
| GET | `/changes/priorities` | Covered | Get-FosTOPdeskChangePriority |  |
| GET | `/changes/settings` | Covered | Get-FosTOPdeskChangeSetting |  |
| GET | `/changes/types` | Covered | Get-FosTOPdeskChangeType |  |
| GET | `/managerAuthorizableActivities/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskManagerAuthorizableActivityAttachment |  |
| GET | `/managerAuthorizableActivities/{id}` | Covered | Get-FosTOPdeskManagerAuthorizableActivity |  |
| POST | `/managerAuthorizableActivities/{id}/attachments` | Covered | New-FosTOPdeskManagerAuthorizableActivityAttachment |  |
| GET | `/managerAuthorizableActivities/{id}/change/attachments/{attachmentId}` | Covered | Get-FosTOPdeskManagerAuthorizableActivityChangeAttachment |  |
| GET | `/managerAuthorizableActivities/{id}/change/progresstrail` | Covered | Get-FosTOPdeskManagerAuthorizableActivityChangeProgresstrail |  |
| GET | `/managerAuthorizableActivities/{id}/change/requests` | Covered | Get-FosTOPdeskManagerAuthorizableActivityChangeRequest |  |
| PUT | `/managerAuthorizableActivities/{id}/managerAction` | Covered | Set-FosTOPdeskManagerAuthorizableActivityManagerAction |  |
| GET | `/managerAuthorizableActivities/{id}/progresstrail` | Covered | Get-FosTOPdeskManagerAuthorizableActivityProgresstrail |  |
| POST | `/managerAuthorizableActivities/{id}/progresstrail` | Covered | New-FosTOPdeskManagerAuthorizableActivityProgresstrail |  |
| GET | `/managerAuthorizableActivities/{id}/requests` | Covered | Get-FosTOPdeskManagerAuthorizableActivityRequest |  |
| GET | `/managerAuthorizableChanges/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskManagerAuthorizableChangeAttachment |  |
| GET | `/managerAuthorizableChanges/{id}` | Covered | Get-FosTOPdeskManagerAuthorizableChange |  |
| POST | `/managerAuthorizableChanges/{id}/attachments` | Covered | New-FosTOPdeskManagerAuthorizableChangeAttachment |  |
| GET | `/managerAuthorizableChanges/{id}/orderedItems` | Covered | Get-FosTOPdeskManagerAuthorizableChangeOrderedItem |  |
| POST | `/managerAuthorizableChanges/{id}/processingStatusTransitions` | Covered | New-FosTOPdeskManagerAuthorizableChangeProcessingStatusTransition |  |
| GET | `/managerAuthorizableChanges/{id}/progresstrail` | Covered | Get-FosTOPdeskManagerAuthorizableChangeProgresstrail |  |
| POST | `/managerAuthorizableChanges/{id}/progresstrail` | Covered | New-FosTOPdeskManagerAuthorizableChangeProgresstrail |  |
| GET | `/managerAuthorizableChanges/{id}/requests` | Covered | Get-FosTOPdeskManagerAuthorizableChangeRequest |  |
| GET | `/managerAuthorizables` | Covered | Get-FosTOPdeskManagerAuthorizable |  |
| GET | `/operatorChangeActivities` | Covered | Get-FosTOPdeskOperatorChangeActivity |  |
| POST | `/operatorChangeActivities` | Covered | New-FosTOPdeskOperatorChangeActivity |  |
| GET | `/operatorChangeActivities/optionalFields/{tabNumber}/{searchlistName}` | Covered | Get-FosTOPdeskOperatorChangeActivityOptionalField |  |
| DELETE | `/operatorChangeActivities/{entityId}/attachments/{attachmentId}` | Covered | Remove-FosTOPdeskOperatorChangeActivityAttachment |  |
| GET | `/operatorChangeActivities/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskOperatorChangeActivityAttachment |  |
| GET | `/operatorChangeActivities/{identifier}` | Covered | Get-FosTOPdeskOperatorChangeActivity |  |
| PATCH | `/operatorChangeActivities/{identifier}` | Covered | Set-FosTOPdeskOperatorChangeActivity |  |
| DELETE | `/operatorChangeActivities/{identifier}/actions/{actionId}` | Covered | Remove-FosTOPdeskOperatorChangeActivityAction |  |
| DELETE | `/operatorChangeActivities/{identifier}/requests/{requestId}` | Covered | Remove-FosTOPdeskOperatorChangeActivityRequest |  |
| GET | `/operatorChangeActivities/{identifier}/timeRegistration` | Covered | Get-FosTOPdeskOperatorChangeActivityTimeRegistration |  |
| POST | `/operatorChangeActivities/{identifier}/timeRegistration` | Covered | New-FosTOPdeskOperatorChangeActivityTimeRegistration |  |
| POST | `/operatorChangeActivities/{id}/attachments` | Covered | New-FosTOPdeskOperatorChangeActivityAttachment |  |
| GET | `/operatorChangeActivities/{id}/progresstrail` | Covered | Get-FosTOPdeskOperatorChangeActivityProgresstrail |  |
| POST | `/operatorChangeActivities/{id}/progresstrail` | Covered | New-FosTOPdeskOperatorChangeActivityProgresstrail |  |
| GET | `/operatorChangeActivities/{id}/requests` | Covered | Get-FosTOPdeskOperatorChangeActivityRequest |  |
| GET | `/operatorChanges` | Covered | Get-FosTOPdeskOperatorChange |  |
| POST | `/operatorChanges` | Covered | New-FosTOPdeskOperatorChange |  |
| GET | `/operatorChanges/optionalFields/{tabNumber}/{searchlistName}` | Covered | Get-FosTOPdeskOperatorChangeOptionalField |  |
| DELETE | `/operatorChanges/{entityId}/attachments/{attachmentId}` | Covered | Remove-FosTOPdeskOperatorChangeAttachment |  |
| GET | `/operatorChanges/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskOperatorChangeAttachment |  |
| GET | `/operatorChanges/{identifier}` | Covered | Get-FosTOPdeskOperatorChange |  |
| PATCH | `/operatorChanges/{identifier}` | Covered | Set-FosTOPdeskOperatorChange |  |
| DELETE | `/operatorChanges/{identifier}/actions/{actionId}` | Covered | Remove-FosTOPdeskOperatorChangeAction |  |
| POST | `/operatorChanges/{identifier}/archive` | Covered | Invoke-FosTOPdeskOperatorChangeArchive |  |
| POST | `/operatorChanges/{identifier}/cancel` | Covered | Invoke-FosTOPdeskOperatorChangeCancel |  |
| POST | `/operatorChanges/{identifier}/processingStatusTransitions` | Covered | New-FosTOPdeskOperatorChangeProcessingStatusTransition |  |
| DELETE | `/operatorChanges/{identifier}/requests/{requestId}` | Covered | Remove-FosTOPdeskOperatorChangeRequest |  |
| GET | `/operatorChanges/{identifier}/timeRegistration` | Covered | Get-FosTOPdeskOperatorChangeTimeRegistration |  |
| POST | `/operatorChanges/{identifier}/timeRegistration` | Covered | New-FosTOPdeskOperatorChangeTimeRegistration |  |
| POST | `/operatorChanges/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskOperatorChangeUnarchive |  |
| POST | `/operatorChanges/{id}/attachments` | Covered | New-FosTOPdeskOperatorChangeAttachment |  |
| DELETE | `/operatorChanges/{id}/orderedItems` | Covered | Remove-FosTOPdeskOperatorChangeOrderedItem |  |
| GET | `/operatorChanges/{id}/orderedItems` | Covered | Get-FosTOPdeskOperatorChangeOrderedItem |  |
| POST | `/operatorChanges/{id}/orderedItems` | Covered | New-FosTOPdeskOperatorChangeOrderedItem |  |
| DELETE | `/operatorChanges/{id}/persons` | Covered | Remove-FosTOPdeskOperatorChangePerson |  |
| GET | `/operatorChanges/{id}/persons` | Covered | Get-FosTOPdeskOperatorChangePerson |  |
| POST | `/operatorChanges/{id}/persons` | Covered | New-FosTOPdeskOperatorChangePerson |  |
| GET | `/operatorChanges/{id}/progresstrail` | Covered | Get-FosTOPdeskOperatorChangeProgresstrail |  |
| POST | `/operatorChanges/{id}/progresstrail` | Covered | New-FosTOPdeskOperatorChangeProgresstrail |  |
| GET | `/operatorChanges/{id}/requests` | Covered | Get-FosTOPdeskOperatorChangeRequest |  |
| GET | `/requesterChanges` | Covered | Get-FosTOPdeskRequesterChange |  |
| GET | `/requesterChanges/{entityId}/attachments/{attachmentId}` | Covered | Get-FosTOPdeskRequesterChangeAttachment |  |
| GET | `/requesterChanges/{id}` | Covered | Get-FosTOPdeskRequesterChange |  |
| POST | `/requesterChanges/{id}/attachments` | Covered | New-FosTOPdeskRequesterChangeAttachment |  |
| GET | `/requesterChanges/{id}/orderedItems` | Covered | Get-FosTOPdeskRequesterChangeOrderedItem |  |
| GET | `/requesterChanges/{id}/progresstrail` | Covered | Get-FosTOPdeskRequesterChangeProgresstrail |  |
| POST | `/requesterChanges/{id}/progresstrail` | Covered | New-FosTOPdeskRequesterChangeProgresstrail |  |
| GET | `/requesterChanges/{id}/requests` | Covered | Get-FosTOPdeskRequesterChangeRequest |  |

## custom-action-support.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| POST | `/services/action-v1/api/webhooks/{urlPathSegment}` | Covered | Invoke-FosTOPdeskApiWebhook |  |
| POST | `/services/email-v1/api/send` | Covered | Send-FosTOPdeskEmailV1Api |  |
| POST | `/services/pdf-generator-v1/convert/html` | Covered | New-FosTOPdeskConvertHtml |  |
| POST | `/solutions/multi-barcode-creator-1/qr` | Covered | New-FosTOPdeskMultiBarcodeCreator1Qr |  |

## general.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/archiving-reasons` | Covered | Get-FosTOPdeskArchivingReason |  |
| GET | `/categories` | Covered | Get-FosTOPdeskCategory |  |
| DELETE | `/emails/id/{id}` | Covered | Remove-FosTOPdeskEmail |  |
| GET | `/emails/id/{id}` | Covered | Get-FosTOPdeskEmail |  |
| GET | `/login/operator` | Excluded |  | include/exclude |
| GET | `/login/person` | Excluded |  | include/exclude |
| GET | `/logout` | Excluded |  | include/exclude |
| GET | `/productVersion` | Covered | Get-FosTOPdeskProductVersion |  |
| GET | `/requester/categories` | Covered | Get-FosTOPdeskRequesterCategory |  |
| GET | `/search` | Covered | Get-FosTOPdeskSearch |  |
| GET | `/serviceWindow/lookup/` | Covered | Get-FosTOPdeskServiceWindowLookup |  |
| GET | `/serviceWindow/lookup/{id}` | Covered | Get-FosTOPdeskServiceWindowLookup |  |
| GET | `/timespent-reasons` | Covered | Get-FosTOPdeskTimespentReason |  |
| GET | `/version` | Covered | Get-FosTOPdeskVersion |  |

## incident.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/incidents` | Covered | Get-FosTOPdeskIncident |  |
| POST | `/incidents` | Covered | New-FosTOPdeskIncident |  |
| GET | `/incidents/call_types` | Covered | Get-FosTOPdeskIncidentCallType |  |
| GET | `/incidents/callers/lookup` | Covered | Get-FosTOPdeskCallerLookup |  |
| GET | `/incidents/callers/lookup/{id}` | Covered | Get-FosTOPdeskCallerLookup |  |
| GET | `/incidents/categories` | Covered | Get-FosTOPdeskIncidentCategory |  |
| GET | `/incidents/closure_codes` | Covered | Get-FosTOPdeskIncidentClosureCode |  |
| GET | `/incidents/deescalation-reasons` | Covered | Get-FosTOPdeskIncidentDeescalationReason |  |
| GET | `/incidents/durations` | Covered | Get-FosTOPdeskIncidentDuration |  |
| GET | `/incidents/entry_types` | Covered | Get-FosTOPdeskIncidentEntryType |  |
| GET | `/incidents/escalation-reasons` | Covered | Get-FosTOPdeskIncidentEscalationReason |  |
| GET | `/incidents/free_fields/{tab}/searchlists/{searchlist}` | Covered | Get-FosTOPdeskFreeFieldSearchlist |  |
| GET | `/incidents/id/{id}` | Covered | Get-FosTOPdeskIncident |  |
| PATCH | `/incidents/id/{id}` | Covered | Update-FosTOPdeskIncident |  |
| PUT | `/incidents/id/{id}` | Covered | Set-FosTOPdeskIncident |  |
| GET | `/incidents/id/{id}/actions` | Covered | Get-FosTOPdeskIncidentAction |  |
| PUT | `/incidents/id/{id}/archive` | Covered | Invoke-FosTOPdeskIncidentArchive |  |
| PUT | `/incidents/id/{id}/deescalate` | Covered | Invoke-FosTOPdeskIncidentDeescalate |  |
| PUT | `/incidents/id/{id}/escalate` | Covered | Invoke-FosTOPdeskIncidentEscalate |  |
| GET | `/incidents/id/{id}/images` | Covered | Get-FosTOPdeskIncidentImage |  |
| GET | `/incidents/id/{id}/images/{fileName}` | Covered | Get-FosTOPdeskIncidentImageFile |  |
| GET | `/incidents/id/{id}/progresstrail` | Covered | Get-FosTOPdeskIncidentProgresstrail |  |
| GET | `/incidents/id/{id}/progresstrail/count` | Covered | Get-FosTOPdeskIncidentProgresstrailCount |  |
| GET | `/incidents/id/{id}/requests` | Covered | Get-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/id/{id}/timespent` | Covered | Get-FosTOPdeskIncidentTimespent |  |
| POST | `/incidents/id/{id}/timespent` | Covered | New-FosTOPdeskIncidentTimespent |  |
| PUT | `/incidents/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskIncidentUnarchive |  |
| GET | `/incidents/id/{incidentId}/attachments` | Covered | Get-FosTOPdeskIncidentAttachment |  |
| POST | `/incidents/id/{incidentId}/attachments` | Covered | New-FosTOPdeskIncidentAttachment |  |
| DELETE | `/incidents/id/{incidentId}/attachments/{attachmentId}` | Covered | Remove-FosTOPdeskIncidentAttachment |  |
| GET | `/incidents/id/{incidentId}/attachments/{attachmentId}/download` | Covered | Get-FosTOPdeskAttachmentDownload |  |
| DELETE | `/incidents/id/{incidentid}/actions/{actionid}` | Covered | Remove-FosTOPdeskIncidentAction |  |
| GET | `/incidents/id/{incidentid}/actions/{actionid}` | Covered | Get-FosTOPdeskIncidentAction |  |
| DELETE | `/incidents/id/{incidentid}/requests/{requestid}` | Covered | Remove-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/id/{incidentid}/requests/{requestid}` | Covered | Get-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/impacts` | Covered | Get-FosTOPdeskIncidentImpact |  |
| GET | `/incidents/number/{incidentNumber}/attachments` | SameByAnotherKey | Get-FosTOPdeskIncidentAttachment |  |
| POST | `/incidents/number/{incidentNumber}/attachments` | SameByAnotherKey | New-FosTOPdeskIncidentAttachment |  |
| DELETE | `/incidents/number/{incidentNumber}/attachments/{attachmentId}` | SameByAnotherKey | Remove-FosTOPdeskIncidentAttachment |  |
| DELETE | `/incidents/number/{incidentnumber}/actions/{actionid}` | SameByAnotherKey | Remove-FosTOPdeskIncidentAction |  |
| GET | `/incidents/number/{incidentnumber}/actions/{actionid}` | SameByAnotherKey | Get-FosTOPdeskIncidentAction |  |
| DELETE | `/incidents/number/{incidentnumber}/requests/{requestid}` | SameByAnotherKey | Remove-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/number/{incidentnumber}/requests/{requestid}` | SameByAnotherKey | Get-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/number/{number}` | SameByAnotherKey | Get-FosTOPdeskIncident |  |
| PATCH | `/incidents/number/{number}` | SameByAnotherKey | Update-FosTOPdeskIncident |  |
| PUT | `/incidents/number/{number}` | SameByAnotherKey | Set-FosTOPdeskIncident |  |
| GET | `/incidents/number/{number}/actions` | SameByAnotherKey | Get-FosTOPdeskIncidentAction |  |
| PUT | `/incidents/number/{number}/archive` | SameByAnotherKey | Invoke-FosTOPdeskIncidentArchive |  |
| PUT | `/incidents/number/{number}/deescalate` | SameByAnotherKey | Invoke-FosTOPdeskIncidentDeescalate |  |
| PUT | `/incidents/number/{number}/escalate` | SameByAnotherKey | Invoke-FosTOPdeskIncidentEscalate |  |
| GET | `/incidents/number/{number}/images` | SameByAnotherKey | Get-FosTOPdeskIncidentImage |  |
| GET | `/incidents/number/{number}/images/{fileName}` | SameByAnotherKey | Get-FosTOPdeskIncidentImageFile |  |
| GET | `/incidents/number/{number}/progresstrail` | SameByAnotherKey | Get-FosTOPdeskIncidentProgresstrail |  |
| GET | `/incidents/number/{number}/progresstrail/count` | SameByAnotherKey | Get-FosTOPdeskIncidentProgresstrailCount |  |
| GET | `/incidents/number/{number}/requests` | SameByAnotherKey | Get-FosTOPdeskIncidentRequest |  |
| GET | `/incidents/number/{number}/timespent` | SameByAnotherKey | Get-FosTOPdeskIncidentTimespent |  |
| POST | `/incidents/number/{number}/timespent` | SameByAnotherKey | New-FosTOPdeskIncidentTimespent |  |
| PUT | `/incidents/number/{number}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskIncidentUnarchive |  |
| GET | `/incidents/operatorgroups/lookup` | Covered | Get-FosTOPdeskIncidentOperatorgroupLookup |  |
| GET | `/incidents/operatorgroups/lookup/{id}` | Covered | Get-FosTOPdeskIncidentOperatorgroupLookup |  |
| GET | `/incidents/operators/lookup` | Covered | Get-FosTOPdeskIncidentOperatorLookup |  |
| GET | `/incidents/operators/lookup/{id}` | Covered | Get-FosTOPdeskIncidentOperatorLookup |  |
| GET | `/incidents/priorities` | Covered | Get-FosTOPdeskIncidentPriority |  |
| GET | `/incidents/slas` | Covered | Get-FosTOPdeskIncidentSla |  |
| GET | `/incidents/slas/services` | Covered | Get-FosTOPdeskSlaService |  |
| GET | `/incidents/statuses` | Covered | Get-FosTOPdeskIncidentStatus |  |
| GET | `/incidents/subcategories` | Covered | Get-FosTOPdeskIncidentSubcategory |  |
| GET | `/incidents/timeregistrations` | Covered | Get-FosTOPdeskIncidentTimeregistration |  |
| GET | `/incidents/timeregistrations/{id}` | Covered | Get-FosTOPdeskIncidentTimeregistration |  |
| GET | `/incidents/urgencies` | Covered | Get-FosTOPdeskIncidentUrgency |  |
| GET | `/requester/incidents` | Covered | Get-FosTOPdeskRequesterIncident |  |
| POST | `/requester/incidents` | Covered | New-FosTOPdeskRequesterIncident |  |
| GET | `/requester/incidents/call_types` | Covered | Get-FosTOPdeskRequesterIncidentCallType |  |
| GET | `/requester/incidents/categories` | Covered | Get-FosTOPdeskRequesterIncidentCategory |  |
| GET | `/requester/incidents/id/{id}` | Covered | Get-FosTOPdeskRequesterIncident |  |
| PATCH | `/requester/incidents/id/{id}` | Covered | Set-FosTOPdeskRequesterIncident |  |
| GET | `/requester/incidents/id/{id}/actions` | Covered | Get-FosTOPdeskRequesterIncidentAction |  |
| GET | `/requester/incidents/id/{id}/images` | Covered | Get-FosTOPdeskRequesterIncidentImage |  |
| GET | `/requester/incidents/id/{id}/images/{fileName}` | Covered | Get-FosTOPdeskRequesterIncidentImageFile |  |
| GET | `/requester/incidents/id/{id}/progresstrail` | Covered | Get-FosTOPdeskRequesterIncidentProgresstrail |  |
| GET | `/requester/incidents/id/{id}/progresstrail/count` | Covered | Get-FosTOPdeskRequesterIncidentProgresstrailCount |  |
| GET | `/requester/incidents/id/{id}/requests` | Covered | Get-FosTOPdeskRequesterIncidentRequest |  |
| GET | `/requester/incidents/id/{incidentId}/attachments` | Covered | Get-FosTOPdeskRequesterIncidentAttachment |  |
| POST | `/requester/incidents/id/{incidentId}/attachments` | Covered | New-FosTOPdeskRequesterIncidentAttachment |  |
| GET | `/requester/incidents/id/{incidentId}/attachments/{attachmentId}/download` | Covered | Get-FosTOPdeskIncidentAttachmentDownload |  |
| GET | `/requester/incidents/id/{incidentid}/actions/{actionid}` | Covered | Get-FosTOPdeskRequesterIncidentAction |  |
| GET | `/requester/incidents/id/{incidentid}/requests/{requestid}` | Covered | Get-FosTOPdeskRequesterIncidentRequest |  |
| GET | `/requester/incidents/number/{incidentNumber}/attachments` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentAttachment |  |
| POST | `/requester/incidents/number/{incidentNumber}/attachments` | SameByAnotherKey | New-FosTOPdeskRequesterIncidentAttachment |  |
| GET | `/requester/incidents/number/{incidentnumber}/actions/{actionid}` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentAction |  |
| GET | `/requester/incidents/number/{incidentnumber}/requests/{requestid}` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentRequest |  |
| GET | `/requester/incidents/number/{number}` | SameByAnotherKey | Get-FosTOPdeskRequesterIncident |  |
| PATCH | `/requester/incidents/number/{number}` | SameByAnotherKey | Set-FosTOPdeskRequesterIncident |  |
| GET | `/requester/incidents/number/{number}/actions` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentAction |  |
| GET | `/requester/incidents/number/{number}/images` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentImage |  |
| GET | `/requester/incidents/number/{number}/images/{fileName}` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentImageFile |  |
| GET | `/requester/incidents/number/{number}/progresstrail` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentProgresstrail |  |
| GET | `/requester/incidents/number/{number}/progresstrail/count` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentProgresstrailCount |  |
| GET | `/requester/incidents/number/{number}/requests` | SameByAnotherKey | Get-FosTOPdeskRequesterIncidentRequest |  |
| GET | `/requester/incidents/subcategories` | Covered | Get-FosTOPdeskRequesterIncidentSubcategory |  |

## knowledge-base.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/explorer/migrated` | Covered | Get-FosTOPdeskExplorerMigrated |  |
| GET | `/knowledgeItemStatuses` | Covered | Get-FosTOPdeskKnowledgeItemStatus |  |
| POST | `/knowledgeItemStatuses` | Covered | New-FosTOPdeskKnowledgeItemStatus |  |
| PATCH | `/knowledgeItemStatuses/{identifier}` | Covered | Set-FosTOPdeskKnowledgeItemStatus |  |
| POST | `/knowledgeItemStatuses/{identifier}/archive` | Covered | Invoke-FosTOPdeskKnowledgeItemStatusArchive |  |
| POST | `/knowledgeItemStatuses/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskKnowledgeItemStatusUnarchive |  |
| GET | `/knowledgeItems` | Covered | Get-FosTOPdeskKnowledgeItem |  |
| POST | `/knowledgeItems` | Covered | New-FosTOPdeskKnowledgeItem |  |
| GET | `/knowledgeItems/{identifier}` | Covered | Get-FosTOPdeskKnowledgeItem |  |
| POST | `/knowledgeItems/{identifier}` | Covered | Set-FosTOPdeskKnowledgeItem |  |
| POST | `/knowledgeItems/{identifier}/archive` | Covered | Invoke-FosTOPdeskKnowledgeItemArchive |  |
| GET | `/knowledgeItems/{identifier}/attachments` | Covered | Get-FosTOPdeskKnowledgeItemAttachment |  |
| POST | `/knowledgeItems/{identifier}/attachments` | Covered | New-FosTOPdeskKnowledgeItemAttachment |  |
| DELETE | `/knowledgeItems/{identifier}/attachments/{attachmentIdentifier}` | Covered | Remove-FosTOPdeskKnowledgeItemAttachment |  |
| GET | `/knowledgeItems/{identifier}/attachments/{attachmentIdentifier}/download` | Covered | Get-FosTOPdeskKnowledgeBaseAttachmentDownload |  |
| GET | `/knowledgeItems/{identifier}/branches` | Covered | Get-FosTOPdeskKnowledgeItemBranch |  |
| POST | `/knowledgeItems/{identifier}/branches/link` | Covered | Invoke-FosTOPdeskKnowledgeItemBranchLink |  |
| POST | `/knowledgeItems/{identifier}/branches/unlink` | Covered | Invoke-FosTOPdeskKnowledgeItemBranchUnlink |  |
| POST | `/knowledgeItems/{identifier}/giveFeedback` | Covered | Invoke-FosTOPdeskKnowledgeItemGiveFeedback |  |
| GET | `/knowledgeItems/{identifier}/images` | Covered | Get-FosTOPdeskKnowledgeItemImage |  |
| POST | `/knowledgeItems/{identifier}/images` | Covered | New-FosTOPdeskKnowledgeItemImage |  |
| DELETE | `/knowledgeItems/{identifier}/images/{imageName}` | Covered | Remove-FosTOPdeskKnowledgeItemImage |  |
| GET | `/knowledgeItems/{identifier}/images/{imageName}/download` | Covered | Get-FosTOPdeskImageDownload |  |
| POST | `/knowledgeItems/{identifier}/translations` | Covered | New-FosTOPdeskKnowledgeItemTranslation |  |
| DELETE | `/knowledgeItems/{identifier}/translations/{language}` | Covered | Remove-FosTOPdeskKnowledgeItemTranslation |  |
| POST | `/knowledgeItems/{identifier}/translations/{language}` | Covered | Set-FosTOPdeskKnowledgeItemTranslation |  |
| POST | `/knowledgeItems/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskKnowledgeItemUnarchive |  |

## lookandfeel.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/myLookAndFeelProfile` | Covered | Get-FosTOPdeskMyLookAndFeelProfile |  |
| GET | `/myLookAndFeelProfile/banner` | Covered | Get-FosTOPdeskMyLookAndFeelProfileBanner |  |
| GET | `/myLookAndFeelProfile/logo` | Covered | Get-FosTOPdeskMyLookAndFeelProfileLogo |  |

## oauth.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/.well-known/oauth-authorization-server` | Excluded |  | include/exclude |
| POST | `/oauth/token` | Excluded |  | include/exclude |
| GET | `/services/oauth/authorize` | Excluded |  | include/exclude |

## operations-management.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/operationalActivities` | Covered | Get-FosTOPdeskOperationalActivity |  |
| POST | `/operationalActivities` | Covered | New-FosTOPdeskOperationalActivity |  |
| GET | `/operationalActivities/groupings` | Covered | Get-FosTOPdeskOperationalActivityGrouping |  |
| GET | `/operationalActivities/reasonsForAnomaly` | Covered | Get-FosTOPdeskOperationalActivityReasonsForAnomaly |  |
| GET | `/operationalActivities/reasonsForSkipping` | Covered | Get-FosTOPdeskOperationalActivityReasonsForSkipping |  |
| GET | `/operationalActivities/schemas` | Covered | Get-FosTOPdeskOperationalActivitySchema |  |
| GET | `/operationalActivities/settings` | Covered | Get-FosTOPdeskOperationalActivitySetting |  |
| GET | `/operationalActivities/statuses` | Covered | Get-FosTOPdeskOperationalActivityStatus |  |
| GET | `/operationalActivities/types` | Covered | Get-FosTOPdeskOperationalActivityType |  |
| GET | `/operationalActivities/{identifier}` | Covered | Get-FosTOPdeskOperationalActivity |  |
| PATCH | `/operationalActivities/{identifier}` | Covered | Set-FosTOPdeskOperationalActivity |  |
| POST | `/operationalActivities/{identifier}` | Covered | Update-FosTOPdeskOperationalActivity |  |
| GET | `/operationalActivities/{identifier}/actions` | Covered | Get-FosTOPdeskOperationalActivityAction |  |
| POST | `/operationalActivities/{identifier}/actions` | Covered | New-FosTOPdeskOperationalActivityAction |  |
| GET | `/operationalActivities/{identifier}/attachments` | Covered | Get-FosTOPdeskOperationalActivityAttachment |  |
| POST | `/operationalActivities/{identifier}/attachments/upload` | Covered | New-FosTOPdeskOperationalActivityAttachment |  |
| GET | `/operationalActivities/{identifier}/attachments/{attachmentId}/download` | Covered | Get-FosTOPdeskOperationsManagementAttachmentDownload |  |
| GET | `/operationalActivities/{identifier}/emails` | Covered | Get-FosTOPdeskOperationalActivityEmail |  |
| GET | `/operationalActivities/{identifier}/emails/{emailId}` | Covered | Get-FosTOPdeskOperationalActivityEmail |  |
| POST | `/operationalActivities/{identifier}/linkedAssets` | Covered | New-FosTOPdeskOperationalActivityLinkedAsset |  |
| GET | `/operationalActivities/{identifier}/linkedBranches` | Covered | Get-FosTOPdeskOperationalActivityLinkedBranch |  |
| POST | `/operationalActivities/{identifier}/linkedBranches` | Covered | New-FosTOPdeskOperationalActivityLinkedBranch |  |
| GET | `/operationalActivities/{identifier}/linkedLocations` | Covered | Get-FosTOPdeskOperationalActivityLinkedLocation |  |
| POST | `/operationalActivities/{identifier}/linkedLocations` | Covered | New-FosTOPdeskOperationalActivityLinkedLocation |  |
| GET | `/operationalActivities/{identifier}/linkedObjects` | Covered | Get-FosTOPdeskOperationalActivityLinkedObject |  |
| GET | `/operationalActivities/{identifier}/requests` | Covered | Get-FosTOPdeskOperationalActivityRequest |  |
| POST | `/operationalActivities/{identifier}/requests/{requestId}` | Covered | Set-FosTOPdeskOperationalActivityRequest |  |
| GET | `/operationalActivities/{identifier}/timeRegistrations` | Covered | Get-FosTOPdeskOperationalActivityTimeRegistration |  |
| POST | `/operationalActivities/{identifier}/timeRegistrations` | Covered | New-FosTOPdeskOperationalActivityTimeRegistration |  |
| GET | `/operationalSeries/{identifier}` | Covered | Get-FosTOPdeskOperationalSeries |  |

## reservations.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/facilityOccupancies` | Covered | Get-FosTOPdeskFacilityOccupancy |  |
| GET | `/overviewReservations` | Covered | Get-FosTOPdeskOverviewReservation |  |
| GET | `/overviewReservations/number/{number}` | SameByAnotherKey | Get-FosTOPdeskOverviewReservation |  |
| GET | `/overviewReservations/{id}` | Covered | Get-FosTOPdeskOverviewReservation |  |
| POST | `/requester/reservations` | Covered | New-FosTOPdeskRequesterReservation |  |
| GET | `/reservableAssets` | Covered | Get-FosTOPdeskReservableAsset |  |
| GET | `/reservableAssets/{identifier}/reservableInterval` | Covered | Get-FosTOPdeskReservableAssetReservableInterval |  |
| GET | `/reservableLocations` | Covered | Get-FosTOPdeskReservableLocation |  |
| GET | `/reservableLocations/{id}` | Covered | Get-FosTOPdeskReservableLocation |  |
| GET | `/reservableLocations/{id}/reservableInterval` | Covered | Get-FosTOPdeskReservableLocationReservableInterval |  |
| GET | `/reservableServices` | Covered | Get-FosTOPdeskReservableService |  |
| GET | `/reservableServices/{id}` | Covered | Get-FosTOPdeskReservableService |  |
| GET | `/reservationCancellationReasons` | Covered | Get-FosTOPdeskReservationCancellationReason |  |
| POST | `/reservationCancellationReasons` | Covered | New-FosTOPdeskReservationCancellationReason |  |
| PATCH | `/reservationCancellationReasons/{identifier}` | Covered | Set-FosTOPdeskReservationCancellationReason |  |
| POST | `/reservationCancellationReasons/{identifier}/archive` | Covered | Invoke-FosTOPdeskReservationCancellationReasonArchive |  |
| POST | `/reservationCancellationReasons/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskReservationCancellationReasonUnarchive |  |
| GET | `/reservationProcessingStatus` | Covered | Get-FosTOPdeskReservationProcessingStatus |  |
| POST | `/reservationProcessingStatus` | Covered | New-FosTOPdeskReservationProcessingStatus |  |
| PATCH | `/reservationProcessingStatus/{identifier}` | Covered | Set-FosTOPdeskReservationProcessingStatus |  |
| POST | `/reservationProcessingStatus/{identifier}/archive` | Covered | Invoke-FosTOPdeskReservationProcessingStatusArchive |  |
| POST | `/reservationProcessingStatus/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskReservationProcessingStatusUnarchive |  |
| GET | `/reservationRejectionReasons` | Covered | Get-FosTOPdeskReservationRejectionReason |  |
| POST | `/reservationRejectionReasons` | Covered | New-FosTOPdeskReservationRejectionReason |  |
| PATCH | `/reservationRejectionReasons/{identifier}` | Covered | Set-FosTOPdeskReservationRejectionReason |  |
| POST | `/reservationRejectionReasons/{identifier}/archive` | Covered | Invoke-FosTOPdeskReservationRejectionReasonArchive |  |
| POST | `/reservationRejectionReasons/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskReservationRejectionReasonUnarchive |  |
| GET | `/reservations` | Covered | Get-FosTOPdeskReservation |  |
| POST | `/reservations` | Covered | New-FosTOPdeskReservation |  |
| GET | `/reservations/number/{number}` | SameByAnotherKey | Get-FosTOPdeskReservation |  |
| PATCH | `/reservations/number/{number}` | SameByAnotherKey | Set-FosTOPdeskReservation |  |
| GET | `/reservations/{identifier}` | Covered | Get-FosTOPdeskReservation |  |
| PATCH | `/reservations/{identifier}` | Covered | Set-FosTOPdeskReservation |  |
| POST | `/reservations/{identifier}/approve` | Covered | Approve-FosTOPdeskReservation |  |
| GET | `/reservations/{identifier}/attachments` | Covered | Get-FosTOPdeskReservationAttachment |  |
| POST | `/reservations/{identifier}/attachments` | Covered | New-FosTOPdeskReservationAttachment |  |
| POST | `/reservations/{identifier}/cancel` | Covered | Invoke-FosTOPdeskReservationCancel |  |
| POST | `/reservations/{identifier}/makeRecurrent/dates` | Covered | New-FosTOPdeskReservationMakeRecurrentDate |  |
| POST | `/reservations/{identifier}/occurrences/dates` | Covered | New-FosTOPdeskReservationOccurrenceDate |  |
| PUT | `/reservations/{identifier}/occurrences/dates` | Covered | Set-FosTOPdeskReservationOccurrenceDate |  |
| POST | `/reservations/{identifier}/participants/add` | Covered | Add-FosTOPdeskReservationParticipant |  |
| POST | `/reservations/{identifier}/participants/remove` | Covered | Remove-FosTOPdeskReservationParticipant |  |
| POST | `/reservations/{identifier}/reject` | Covered | Deny-FosTOPdeskReservation |  |
| POST | `/reservations/{identifier}/reschedule` | Covered | Invoke-FosTOPdeskReservationReschedule |  |
| POST | `/reservations/{identifier}/reservedFacilities/add` | Covered | Add-FosTOPdeskReservationReservedFacility |  |
| POST | `/reservations/{identifier}/reservedFacilities/move` | Covered | Move-FosTOPdeskReservationReservedFacility |  |
| POST | `/reservations/{identifier}/reservedFacilities/remove` | Covered | Remove-FosTOPdeskReservationReservedFacility |  |
| POST | `/reservations/{identifier}/reservedServices` | Covered | New-FosTOPdeskReservationReservedService |  |
| GET | `/reservationsOptionalSearchlist/{tab}/{searchlist}` | Covered | Get-FosTOPdeskReservationsOptionalSearchlist |  |
| POST | `/reservationsOptionalSearchlist/{tab}/{searchlist}` | Covered | New-FosTOPdeskReservationsOptionalSearchlist |  |
| PATCH | `/reservationsOptionalSearchlist/{tab}/{searchlist}/{identifier}` | Covered | Set-FosTOPdeskReservationsOptionalSearchlist |  |
| POST | `/reservationsOptionalSearchlist/{tab}/{searchlist}/{identifier}/archive` | Covered | Invoke-FosTOPdeskReservationsOptionalSearchlistArchive |  |
| POST | `/reservationsOptionalSearchlist/{tab}/{searchlist}/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskReservationsOptionalSearchlistUnarchive |  |
| GET | `/serviceTypes` | Covered | Get-FosTOPdeskServiceType |  |
| POST | `/serviceTypes` | Covered | New-FosTOPdeskServiceType |  |
| PATCH | `/serviceTypes/{identifier}` | Covered | Set-FosTOPdeskServiceType |  |
| POST | `/serviceTypes/{identifier}/archive` | Covered | Invoke-FosTOPdeskServiceTypeArchive |  |
| POST | `/serviceTypes/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskServiceTypeUnarchive |  |

## services.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/services` | Covered | Get-FosTOPdeskService |  |
| POST | `/services` | Covered | New-FosTOPdeskService |  |
| GET | `/services/{id}` | Covered | Get-FosTOPdeskService |  |
| GET | `/services/{id}/linkedAssets` | Covered | Get-FosTOPdeskServiceLinkedAsset |  |
| POST | `/services/{id}/linkedAssets` | Covered | New-FosTOPdeskServiceLinkedAsset |  |
| DELETE | `/services/{id}/linkedAssets/{objectId}` | Covered | Remove-FosTOPdeskServiceLinkedAsset |  |
| PUT | `/services/{id}/linkedAssets/{objectId}` | Covered | Set-FosTOPdeskServiceLinkedAsset |  |

## settings.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/currency` | Covered | Get-FosTOPdeskCurrency |  |
| GET | `/optionalfields/{table}/fields/{type}` | Covered | Get-FosTOPdeskOptionalfieldField |  |

## supporting-files.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/avatars/operator/{id}` | Covered | Get-FosTOPdeskAvatarOperator |  |
| GET | `/avatars/person/{id}` | Covered | Get-FosTOPdeskAvatarPerson |  |
| GET | `/branches` | Covered | Get-FosTOPdeskBranch |  |
| POST | `/branches` | Covered | New-FosTOPdeskBranch |  |
| GET | `/branches/buildingLevels` | Covered | Get-FosTOPdeskBranchBuildingLevel |  |
| GET | `/branches/designations` | Covered | Get-FosTOPdeskBranchDesignation |  |
| GET | `/branches/energyPerformances` | Covered | Get-FosTOPdeskBranchEnergyPerformance |  |
| GET | `/branches/environmentalImpacts` | Covered | Get-FosTOPdeskBranchEnvironmentalImpact |  |
| GET | `/branches/free_fields/{tab}/searchlists/{searchlist}` | Covered | Get-FosTOPdeskBranchFreeFieldSearchlist |  |
| GET | `/branches/id/{id}` | Covered | Get-FosTOPdeskBranch |  |
| PATCH | `/branches/id/{id}` | Covered | Update-FosTOPdeskBranch |  |
| PUT | `/branches/id/{id}` | Covered | Set-FosTOPdeskBranch |  |
| PATCH | `/branches/id/{id}/archive` | SameByAnotherKey | Invoke-FosTOPdeskBranchArchive |  |
| PUT | `/branches/id/{id}/archive` | Covered | Invoke-FosTOPdeskBranchArchive |  |
| GET | `/branches/id/{id}/attachments` | Covered | Get-FosTOPdeskBranchAttachment |  |
| POST | `/branches/id/{id}/attachments` | Covered | New-FosTOPdeskBranchAttachment |  |
| DELETE | `/branches/id/{id}/attachments/{attachmentId}` | Covered | Remove-FosTOPdeskBranchAttachment |  |
| GET | `/branches/id/{id}/attachments/{attachmentId}/download` | Covered | Get-FosTOPdeskSupportingFilesAttachmentDownload |  |
| PATCH | `/branches/id/{id}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskBranchUnarchive |  |
| PUT | `/branches/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskBranchUnarchive |  |
| GET | `/branches/listedBuildings` | Covered | Get-FosTOPdeskBranchListedBuilding |  |
| GET | `/branches/lookup` | Covered | Get-FosTOPdeskBranchLookup |  |
| GET | `/branches/lookup/{id}` | Covered | Get-FosTOPdeskBranchLookup |  |
| GET | `/budgetholders` | Covered | Get-FosTOPdeskBudgetholder |  |
| POST | `/budgetholders` | Covered | New-FosTOPdeskBudgetholder |  |
| DELETE | `/budgetholders/id/{id}` | Covered | Remove-FosTOPdeskBudgetholder |  |
| PATCH | `/budgetholders/id/{id}` | Covered | Set-FosTOPdeskBudgetholder |  |
| PATCH | `/budgetholders/id/{id}/archive` | Covered | Invoke-FosTOPdeskBudgetholderArchive |  |
| PATCH | `/budgetholders/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskBudgetholderUnarchive |  |
| GET | `/countries` | Covered | Get-FosTOPdeskCountry |  |
| GET | `/departments` | Covered | Get-FosTOPdeskDepartment |  |
| POST | `/departments` | Covered | New-FosTOPdeskDepartment |  |
| DELETE | `/departments/id/{id}` | Covered | Remove-FosTOPdeskDepartment |  |
| PATCH | `/departments/id/{id}` | Covered | Set-FosTOPdeskDepartment |  |
| PATCH | `/departments/id/{id}/archive` | Covered | Invoke-FosTOPdeskDepartmentArchive |  |
| PATCH | `/departments/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskDepartmentUnarchive |  |
| GET | `/languages` | Covered | Get-FosTOPdeskLanguage |  |
| GET | `/locations` | Covered | Get-FosTOPdeskLocation |  |
| POST | `/locations` | Covered | New-FosTOPdeskLocation |  |
| GET | `/locations/building_zones` | Covered | Get-FosTOPdeskLocationBuildingZone |  |
| GET | `/locations/ceiling_coverings` | Covered | Get-FosTOPdeskLocationCeilingCovering |  |
| GET | `/locations/floor_coverings` | Covered | Get-FosTOPdeskLocationFloorCovering |  |
| GET | `/locations/free_fields/{tab}/searchlists/{searchlist}` | Covered | Get-FosTOPdeskLocationFreeFieldSearchlist |  |
| GET | `/locations/functional_uses` | Covered | Get-FosTOPdeskLocationFunctionalUs |  |
| GET | `/locations/glass_materials` | Covered | Get-FosTOPdeskLocationGlassMaterial |  |
| GET | `/locations/id/{id}` | Covered | Get-FosTOPdeskLocation |  |
| PATCH | `/locations/id/{id}` | Covered | Update-FosTOPdeskLocation |  |
| PUT | `/locations/id/{id}` | Covered | Set-FosTOPdeskLocation |  |
| PATCH | `/locations/id/{id}/archive` | SameByAnotherKey | Invoke-FosTOPdeskLocationArchive |  |
| PUT | `/locations/id/{id}/archive` | Covered | Invoke-FosTOPdeskLocationArchive |  |
| PATCH | `/locations/id/{id}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskLocationUnarchive |  |
| PUT | `/locations/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskLocationUnarchive |  |
| GET | `/locations/lookup` | Covered | Get-FosTOPdeskLocationLookup |  |
| GET | `/locations/lookup/{id}` | Covered | Get-FosTOPdeskLocationLookup |  |
| GET | `/locations/statuses` | Covered | Get-FosTOPdeskLocationStatus |  |
| GET | `/locations/types` | Covered | Get-FosTOPdeskLocationType |  |
| GET | `/locations/wall_coverings` | Covered | Get-FosTOPdeskLocationWallCovering |  |
| GET | `/operatorgroups` | Covered | Get-FosTOPdeskOperatorgroup |  |
| POST | `/operatorgroups` | Covered | New-FosTOPdeskOperatorgroup |  |
| GET | `/operatorgroups/id/{id}` | Covered | Get-FosTOPdeskOperatorgroup |  |
| PATCH | `/operatorgroups/id/{id}` | Covered | Update-FosTOPdeskOperatorgroup |  |
| PUT | `/operatorgroups/id/{id}` | Covered | Set-FosTOPdeskOperatorgroup |  |
| PATCH | `/operatorgroups/id/{id}/archive` | SameByAnotherKey | Invoke-FosTOPdeskOperatorgroupArchive |  |
| PUT | `/operatorgroups/id/{id}/archive` | Covered | Invoke-FosTOPdeskOperatorgroupArchive |  |
| GET | `/operatorgroups/id/{id}/operators` | Covered | Get-FosTOPdeskOperatorgroupOperator |  |
| PATCH | `/operatorgroups/id/{id}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskOperatorgroupUnarchive |  |
| PUT | `/operatorgroups/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskOperatorgroupUnarchive |  |
| GET | `/operatorgroups/lookup` | Covered | Get-FosTOPdeskSupportingFilesOperatorgroupLookup |  |
| GET | `/operatorgroups/lookup/{id}` | Covered | Get-FosTOPdeskSupportingFilesOperatorgroupLookup |  |
| GET | `/operators` | Covered | Get-FosTOPdeskOperator |  |
| POST | `/operators` | Covered | New-FosTOPdeskOperator |  |
| GET | `/operators/current` | Covered | Get-FosTOPdeskOperatorCurrent |  |
| GET | `/operators/current/id` | Covered | Get-FosTOPdeskCurrentId |  |
| GET | `/operators/current/settings` | Covered | Get-FosTOPdeskCurrentSetting |  |
| GET | `/operators/filters/branch` | Covered | Get-FosTOPdeskFilterBranch |  |
| GET | `/operators/filters/category` | Covered | Get-FosTOPdeskFilterCategory |  |
| GET | `/operators/filters/operator` | Covered | Get-FosTOPdeskFilterOperator |  |
| GET | `/operators/free_fields/{tab}/searchlists/{searchlist}` | Covered | Get-FosTOPdeskOperatorFreeFieldSearchlist |  |
| POST | `/operators/free_fields/{tab}/searchlists/{searchlist}` | Covered | New-FosTOPdeskOperatorFreeFieldSearchlist |  |
| GET | `/operators/id/{id}` | Covered | Get-FosTOPdeskOperator |  |
| PATCH | `/operators/id/{id}` | Covered | Update-FosTOPdeskOperator |  |
| PUT | `/operators/id/{id}` | Covered | Set-FosTOPdeskOperator |  |
| PATCH | `/operators/id/{id}/archive` | SameByAnotherKey | Invoke-FosTOPdeskOperatorArchive |  |
| PUT | `/operators/id/{id}/archive` | Covered | Invoke-FosTOPdeskOperatorArchive |  |
| DELETE | `/operators/id/{id}/filters/branch` | Covered | Remove-FosTOPdeskOperatorFilterBranch |  |
| GET | `/operators/id/{id}/filters/branch` | Covered | Get-FosTOPdeskOperatorFilterBranch |  |
| POST | `/operators/id/{id}/filters/branch` | Covered | New-FosTOPdeskOperatorFilterBranch |  |
| DELETE | `/operators/id/{id}/filters/category` | Covered | Remove-FosTOPdeskOperatorFilterCategory |  |
| GET | `/operators/id/{id}/filters/category` | Covered | Get-FosTOPdeskOperatorFilterCategory |  |
| POST | `/operators/id/{id}/filters/category` | Covered | New-FosTOPdeskOperatorFilterCategory |  |
| DELETE | `/operators/id/{id}/filters/operator` | Covered | Remove-FosTOPdeskOperatorFilterOperator |  |
| GET | `/operators/id/{id}/filters/operator` | Covered | Get-FosTOPdeskOperatorFilterOperator |  |
| POST | `/operators/id/{id}/filters/operator` | Covered | New-FosTOPdeskOperatorFilterOperator |  |
| DELETE | `/operators/id/{id}/operatorgroups` | Covered | Remove-FosTOPdeskOperatorOperatorgroup |  |
| GET | `/operators/id/{id}/operatorgroups` | Covered | Get-FosTOPdeskOperatorOperatorgroup |  |
| POST | `/operators/id/{id}/operatorgroups` | Covered | New-FosTOPdeskOperatorOperatorgroup |  |
| DELETE | `/operators/id/{id}/permissiongroups` | Covered | Remove-FosTOPdeskOperatorPermissiongroup |  |
| GET | `/operators/id/{id}/permissiongroups` | Covered | Get-FosTOPdeskOperatorPermissiongroup |  |
| POST | `/operators/id/{id}/permissiongroups` | Covered | New-FosTOPdeskOperatorPermissiongroup |  |
| PATCH | `/operators/id/{id}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskOperatorUnarchive |  |
| PUT | `/operators/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskOperatorUnarchive |  |
| GET | `/operators/lookup` | Covered | Get-FosTOPdeskSupportingFilesOperatorLookup |  |
| GET | `/operators/lookup/{id}` | Covered | Get-FosTOPdeskSupportingFilesOperatorLookup |  |
| GET | `/permissiongroups` | Covered | Get-FosTOPdeskPermissiongroup |  |
| GET | `/personExtraFieldAEntries` | Covered | Get-FosTOPdeskPersonExtraFieldAEntry |  |
| POST | `/personExtraFieldAEntries` | Covered | New-FosTOPdeskPersonExtraFieldAEntry |  |
| GET | `/personExtraFieldBEntries` | Covered | Get-FosTOPdeskPersonExtraFieldBEntry |  |
| POST | `/personExtraFieldBEntries` | Covered | New-FosTOPdeskPersonExtraFieldBEntry |  |
| GET | `/persongroups` | Covered | Get-FosTOPdeskPersongroup |  |
| POST | `/persongroups` | Covered | New-FosTOPdeskPersongroup |  |
| POST | `/persongroups/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskPersongroupUnarchive |  |
| GET | `/persongroups/lookup` | Covered | Get-FosTOPdeskPersongroupLookup |  |
| GET | `/persongroups/lookup/{id}` | Covered | Get-FosTOPdeskPersongroupLookup |  |
| GET | `/persongroups/{id}` | Covered | Get-FosTOPdeskPersongroup |  |
| PATCH | `/persongroups/{id}` | Covered | Set-FosTOPdeskPersongroup |  |
| POST | `/persongroups/{id}/archive` | Covered | Invoke-FosTOPdeskPersongroupArchive |  |
| GET | `/persongroups/{id}/persons` | Covered | Get-FosTOPdeskPersongroupPerson |  |
| GET | `/persons` | Covered | Get-FosTOPdeskPerson |  |
| POST | `/persons` | Covered | New-FosTOPdeskPerson |  |
| GET | `/persons/count` | Covered | Get-FosTOPdeskPersonCount |  |
| GET | `/persons/current` | Covered | Get-FosTOPdeskPersonCurrent |  |
| GET | `/persons/free_fields/{tab}/searchlists/{searchlist}` | Covered | Get-FosTOPdeskPersonFreeFieldSearchlist |  |
| POST | `/persons/free_fields/{tab}/searchlists/{searchlist}` | Covered | New-FosTOPdeskPersonFreeFieldSearchlist |  |
| PATCH | `/persons/id/{id}/archive` | SameByAnotherKey | Invoke-FosTOPdeskPersonArchive |  |
| PUT | `/persons/id/{id}/archive` | Covered | Invoke-FosTOPdeskPersonArchive |  |
| GET | `/persons/id/{id}/avatar` | Covered | Get-FosTOPdeskPersonAvatar |  |
| PATCH | `/persons/id/{id}/unarchive` | SameByAnotherKey | Invoke-FosTOPdeskPersonUnarchive |  |
| PUT | `/persons/id/{id}/unarchive` | Covered | Invoke-FosTOPdeskPersonUnarchive |  |
| GET | `/persons/lookup` | Covered | Get-FosTOPdeskPersonLookup |  |
| GET | `/persons/lookup/{id}` | Covered | Get-FosTOPdeskPersonLookup |  |
| GET | `/persons/{id}` | Covered | Get-FosTOPdeskPerson |  |
| PATCH | `/persons/{id}` | Covered | Set-FosTOPdeskPerson |  |
| GET | `/persons/{id}/contract` | Covered | Get-FosTOPdeskPersonContract |  |
| PATCH | `/persons/{id}/contract` | Covered | Set-FosTOPdeskPersonContract |  |
| GET | `/persons/{id}/persongroups` | Covered | Get-FosTOPdeskPersonPersongroup |  |
| GET | `/persons/{id}/privateDetails` | Covered | Get-FosTOPdeskPersonPrivateDetail |  |
| PATCH | `/persons/{id}/privateDetails` | Covered | Set-FosTOPdeskPersonPrivateDetail |  |
| POST | `/picture` | Covered | New-FosTOPdeskPicture |  |
| GET | `/picture/{id}` | Covered | Get-FosTOPdeskPicture |  |
| GET | `/requester/avatars/operator/{id}` | Covered | Get-FosTOPdeskRequesterAvatarOperator |  |
| GET | `/requester/branches` | Covered | Get-FosTOPdeskRequesterBranch |  |
| GET | `/requester/locations` | Covered | Get-FosTOPdeskRequesterLocation |  |
| GET | `/requester/persons` | Covered | Get-FosTOPdeskRequesterPerson |  |
| GET | `/requester/persons/count` | Covered | Get-FosTOPdeskRequesterPersonCount |  |
| GET | `/requester/persons/{id}` | Covered | Get-FosTOPdeskRequesterPerson |  |
| GET | `/supplierContacts` | Covered | Get-FosTOPdeskSupplierContact |  |
| GET | `/supplierContacts/{id}` | Covered | Get-FosTOPdeskSupplierContact |  |
| GET | `/suppliers` | Covered | Get-FosTOPdeskSupplier |  |
| GET | `/suppliers/lookup` | Covered | Get-FosTOPdeskSupplierLookup |  |
| GET | `/suppliers/lookup/{id}` | Covered | Get-FosTOPdeskSupplierLookup |  |
| GET | `/suppliers/{id}` | Covered | Get-FosTOPdeskSupplier |  |

## task-notifications.yaml

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| POST | `/tasknotifications/custom` | Covered | Send-FosTOPdeskTasknotificationCustom |  |

## visitors.json

| Method | Path | Status | Cmdlet | Why |
|---|---|---|---|---|
| GET | `/badges` | Covered | Get-FosTOPdeskBadge |  |
| POST | `/badges` | Covered | New-FosTOPdeskBadge |  |
| PATCH | `/badges/{identifier}` | Covered | Set-FosTOPdeskBadge |  |
| POST | `/badges/{identifier}/archive` | Covered | Invoke-FosTOPdeskBadgeArchive |  |
| POST | `/badges/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskBadgeUnarchive |  |
| GET | `/carParks` | Covered | Get-FosTOPdeskCarPark |  |
| POST | `/carParks` | Covered | New-FosTOPdeskCarPark |  |
| PATCH | `/carParks/{identifier}` | Covered | Set-FosTOPdeskCarPark |  |
| POST | `/carParks/{identifier}/archive` | Covered | Invoke-FosTOPdeskCarParkArchive |  |
| POST | `/carParks/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskCarParkUnarchive |  |
| GET | `/identificationTypes` | Covered | Get-FosTOPdeskIdentificationType |  |
| POST | `/identificationTypes` | Covered | New-FosTOPdeskIdentificationType |  |
| PATCH | `/identificationTypes/{identifier}` | Covered | Set-FosTOPdeskIdentificationType |  |
| POST | `/identificationTypes/{identifier}/archive` | Covered | Invoke-FosTOPdeskIdentificationTypeArchive |  |
| POST | `/identificationTypes/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskIdentificationTypeUnarchive |  |
| GET | `/requester/visitors` | Covered | Get-FosTOPdeskRequesterVisitor |  |
| GET | `/requester/visitors/{identifier}` | Covered | Get-FosTOPdeskRequesterVisitor |  |
| PATCH | `/requester/visitors/{identifier}` | Covered | Set-FosTOPdeskRequesterVisitor |  |
| GET | `/requester/visitors/{identifier}/attachments` | Covered | Get-FosTOPdeskRequesterVisitorAttachment |  |
| POST | `/requester/visitors/{identifier}/attachments` | Covered | New-FosTOPdeskRequesterVisitorAttachment |  |
| DELETE | `/requester/visitors/{identifier}/attachments/{id}` | Covered | Remove-FosTOPdeskRequesterVisitorAttachment |  |
| GET | `/visitorOptionalSearchlist/{tab}/{searchlist}` | Covered | Get-FosTOPdeskVisitorOptionalSearchlist |  |
| POST | `/visitorOptionalSearchlist/{tab}/{searchlist}` | Covered | New-FosTOPdeskVisitorOptionalSearchlist |  |
| PATCH | `/visitorOptionalSearchlist/{tab}/{searchlist}/{identifier}` | Covered | Set-FosTOPdeskVisitorOptionalSearchlist |  |
| POST | `/visitorOptionalSearchlist/{tab}/{searchlist}/{identifier}/archive` | Covered | Invoke-FosTOPdeskVisitorOptionalSearchlistArchive |  |
| POST | `/visitorOptionalSearchlist/{tab}/{searchlist}/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskVisitorOptionalSearchlistUnarchive |  |
| GET | `/visitors` | Covered | Get-FosTOPdeskVisitor |  |
| POST | `/visitors` | Covered | New-FosTOPdeskVisitor |  |
| GET | `/visitors/{identifier}` | Covered | Get-FosTOPdeskVisitor |  |
| PATCH | `/visitors/{identifier}` | Covered | Set-FosTOPdeskVisitor |  |
| POST | `/visitors/{identifier}/archive` | Covered | Invoke-FosTOPdeskVisitorArchive |  |
| GET | `/visitors/{identifier}/attachments` | Covered | Get-FosTOPdeskVisitorAttachment |  |
| POST | `/visitors/{identifier}/attachments` | Covered | New-FosTOPdeskVisitorAttachment |  |
| DELETE | `/visitors/{identifier}/attachments/{id}` | Covered | Remove-FosTOPdeskVisitorAttachment |  |
| POST | `/visitors/{identifier}/unarchive` | Covered | Invoke-FosTOPdeskVisitorUnarchive |  |
