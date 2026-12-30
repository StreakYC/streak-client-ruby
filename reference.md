# Reference
<details><summary><code>client.<a href="/lib/streak_crm/client.rb">search</a>() -> Streak_crm::Types::SearchResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Searches visible boxes, contacts, and organizations by query, or visible boxes by exact name. Exactly one of query or name must be provided.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.search
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` — Exact box name to search for.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_key:** `Internal::Types::Array[String]` — Pipeline keys to constrain the search to.
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` — Full-text query to search across boxes, contacts, and organizations.
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `Internal::Types::Array[String]` — Stage keys to constrain the search to.
    
</dd>
</dl>

<dl>
<dd>

**team_key:** `Internal::Types::Array[String]` — Team keys to constrain the search to.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## API Keys
<details><summary><code>client.api_keys.<a href="/lib/streak_crm/api_keys/client.rb">get_api_keys</a>() -> Internal::Types::Array[Streak_crm::Types::APIKey]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists API keys owned by the current user
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.api_keys.get_api_keys
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::APIKeys::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.api_keys.<a href="/lib/streak_crm/api_keys/client.rb">create_api_key</a>() -> Streak_crm::Types::APIKey</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates an API key for the current user
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.api_keys.create_api_key
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::APIKeys::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.api_keys.<a href="/lib/streak_crm/api_keys/client.rb">delete_api_key</a>(api_key_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an API key by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.api_keys.delete_api_key(api_key_key: "apiKeyKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**api_key_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::APIKeys::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Boxes
<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_box</a>(box_key:) -> Streak_crm::Types::Box</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a box by key, including its custom fields, linked records and activity statistics.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_box(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">update_box</a>(box_key:, request) -> Streak_crm::Types::Box</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Applies the supplied properties to a box. Omitted or null properties leave values unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.update_box(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**override_validator:** `Internal::Types::Boolean` — Override blocking box validation rules when the current user has permission.
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` — Box notes. An empty string clears the notes.
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` — Stage key in the pipeline. Omit to keep the current or default stage.
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Hash[String, Streak_crm::Types::BoxFieldInput]` — Custom field values keyed by field key. Null entries leave fields unchanged.
    
</dd>
</dl>

<dl>
<dd>

**assigned_to:** `Internal::Types::Array[Streak_crm::Types::AssigneeInput]` — Replaces the list of users in the box's Assigned To column. Identify each user by userKey or email. Send [] to clear all assignees. Omit to assign the creator on create or keep the current assignees on update.
    
</dd>
</dl>

<dl>
<dd>

**linked_box_keys:** `Internal::Types::Array[String]` — Linked boxes. An empty list removes all links.
    
</dd>
</dl>

<dl>
<dd>

**follower_keys:** `Internal::Types::Array[String]` — Users following the box. An empty list removes all followers.
    
</dd>
</dl>

<dl>
<dd>

**contacts:** `Internal::Types::Array[Streak_crm::Types::BoxContactLinkBody]` — Contacts linked to the box. An empty list removes all contacts.
    
</dd>
</dl>

<dl>
<dd>

**organizations:** `Internal::Types::Array[Streak_crm::Types::BoxOrganizationLinkBody]` — Organizations linked to the box. An empty list removes all organizations.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Box name. Empty or omitted values leave the name unchanged.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_key:** `String` — Destination pipeline key when moving a box.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">delete_box</a>(box_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a box and all of its contents. Leaves linked boxes, contacts and orgs untouched.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.delete_box(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">list_box_fields</a>(box_key:) -> Internal::Types::Array[Streak_crm::Types::BoxField]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the box's custom field values in pipeline field order. Unset values are omitted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.list_box_fields(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">update_fields</a>(box_key:, request) -> Internal::Types::Array[Streak_crm::Types::BoxField]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets the supplied custom fields. Null or omitted values clear fields. Date values in this legacy response are epoch-millisecond strings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.update_fields(
  box_key: "boxKey",
  body: [{
    key: "key"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**override_validator:** `Internal::Types::Boolean` — Override blocking box validation rules when the current user has permission.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Streak_crm::Types::BoxFieldBatchUpdateBody]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_box_field</a>(box_key:, field_key:) -> Streak_crm::Types::BoxField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns one custom field value from a box. An unset value is omitted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_box_field(
  box_key: "boxKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">update_field</a>(box_key:, field_key:, request) -> Streak_crm::Types::BoxField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets a custom field value. Omit value or send null to clear the field.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.update_field(
  box_key: "boxKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**override_validator:** `Internal::Types::Boolean` — Override blocking box validation rules when the current user has permission.
    
</dd>
</dl>

<dl>
<dd>

**value:** `Streak_crm::Boxes::Types::BoxFieldUpdateBodyValue` — Field value. Omit or use null to clear the field.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_box_markdown</a>(box_key:) -> String</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the box as one markdown document: an overview, its columns, contacts, organizations, linked boxes, tasks and pipeline, followed by its timeline. Email attachments and files in the timeline carry a download link when Streak can serve the file. Drive folders and forms never have one. A Drive link downloads Google Docs, Slides and Drawings as PDF and Google Sheets as XLSX, and returns HTTP 413 for a file larger than 25 MB. Anyone with a link can download the file without signing in, for 48 hours after this response. Every timestamp is ISO-8601 UTC. The document's structure is best-effort and may change; use the JSON endpoints for a stable contract.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_box_markdown(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**max_tokens:** `Integer` — A token cap for the entire document, counted with OpenAI's o200k_base encoding. It covers the box sections first, then uses the remaining tokens for the timeline. A marker shows where entries were left out. If the box does not fit under the cap, a 400 error shows the minimum it needs. Omit the cap to return the full box.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_recent_boxes</a>() -> Streak_crm::Types::BoxListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns boxes recently viewed by the current user, most recently viewed first. Only accessible boxes are returned, so permission filtering may reduce the number of results. Limits above 20 are clamped to 20.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_recent_boxes
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of items to return. Default: 5, Maximum: 20
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_trending_boxes</a>() -> Streak_crm::Types::TrendingBoxListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns accessible boxes viewed by teammates in the last seven days, ordered by the number of distinct viewers. The current user's views are excluded. Limits above 20 are clamped to 20.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_trending_boxes
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of items to return. Default: 10, Maximum: 20
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">get_timeline</a>(box_key:) -> Streak_crm::Types::BoxTimeline</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns activity visible to the current user. Items are newest first by default. Replies and attachments are grouped under their parent. Use nextPage alone to continue a page with the same filters and order.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.get_timeline(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `Streak_crm::Boxes::Types::GetTimelineRequestDirection` — Chronological order: Descending (default) or Ascending, case insensitive.
    
</dd>
</dl>

<dl>
<dd>

**filters:** `String` — JSON array of activity filters: CALL_LOGS, COMMENTS, FILES, EMAILS, HANGOUTS_CHAT, MEETING_NOTES, CALENDAR_EVENTS, NEWSFEED_BOX_CREATION_MOVE, NEWSFEED_BOX_EDIT, AGENT_RUNS. Omit for all supported activity; an empty array returns none.
    
</dd>
</dl>

<dl>
<dd>

**next_page:** `String` — Opaque continuation token returned as nextPage. It preserves the original limit, direction, start, and filters. Send it without those other parameters.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return. Default: 100000
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">list_contact_boxes</a>(contact_key:) -> Streak_crm::Types::BoxListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns accessible boxes linked to a contact. Pass the returned cursor to continue. hasNextPage indicates whether a continuation cursor is available, even if permission filtering leaves the results empty.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.list_contact_boxes(contact_key: "contactKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contact_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor returned by the previous response. Omit or leave empty to start from the beginning.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">list_organization_boxes</a>(organization_key:) -> Streak_crm::Types::BoxListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns accessible boxes linked to an organization. Pass the returned cursor to continue. hasNextPage indicates whether a continuation cursor is available, even if permission filtering leaves the results empty.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.list_organization_boxes(organization_key: "organizationKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor returned by the previous response. Omit or leave empty to start from the beginning.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">list_boxes</a>(pipeline_key:) -> Streak_crm::Types::BoxListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns boxes the current user can read in a pipeline. Omit limit to return all matching boxes. Pagination is applied before permission filtering.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.list_boxes(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**assigned_to_key:** `String` — Only return boxes assigned to this user. Assigned-only access always limits results to the current user.
    
</dd>
</dl>

<dl>
<dd>

**sort_by:** `Streak_crm::Boxes::Types::ListBoxesRequestSortBy` — Sort order; defaults to creationTimestamp.
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` — Only return boxes in this stage.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return. Maximum: 1000
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">create_box</a>(pipeline_key:, request) -> Streak_crm::Types::Box</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a box in the specified pipeline
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.create_box(
  pipeline_key: "pipelineKey",
  name: "name"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**override_validator:** `Internal::Types::Boolean` — Override blocking box validation rules when the current user has permission.
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` — Box notes. An empty string clears the notes.
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` — Stage key in the pipeline. Omit to keep the current or default stage.
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Hash[String, Streak_crm::Types::BoxFieldInput]` — Custom field values keyed by field key. Null entries leave fields unchanged.
    
</dd>
</dl>

<dl>
<dd>

**assigned_to:** `Internal::Types::Array[Streak_crm::Types::AssigneeInput]` — Replaces the list of users in the box's Assigned To column. Identify each user by userKey or email. Send [] to clear all assignees. Omit to assign the creator on create or keep the current assignees on update.
    
</dd>
</dl>

<dl>
<dd>

**linked_box_keys:** `Internal::Types::Array[String]` — Linked boxes. An empty list removes all links.
    
</dd>
</dl>

<dl>
<dd>

**follower_keys:** `Internal::Types::Array[String]` — Users following the box. An empty list removes all followers.
    
</dd>
</dl>

<dl>
<dd>

**contacts:** `Internal::Types::Array[Streak_crm::Types::BoxContactLinkBody]` — Contacts linked to the box. An empty list removes all contacts.
    
</dd>
</dl>

<dl>
<dd>

**organizations:** `Internal::Types::Array[Streak_crm::Types::BoxOrganizationLinkBody]` — Organizations linked to the box. An empty list removes all organizations.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Name of the new box. Must not be empty.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">batch_delete_boxes</a>(pipeline_key:, request) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes the supplied boxes and their related records. Duplicate keys and missing boxes are ignored.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.batch_delete_boxes(
  pipeline_key: "pipelineKey",
  body: ["string"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">batch_get_boxes</a>(pipeline_key:, request) -> Streak_crm::Types::BoxListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns boxes for the supplied keys. Missing or inaccessible boxes are omitted. All boxes must belong to the pipeline in the URL
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.batch_get_boxes(
  pipeline_key: "pipelineKey",
  body: ["string"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.boxes.<a href="/lib/streak_crm/boxes/client.rb">batch_update_boxes</a>(pipeline_key:, request) -> Streak_crm::Types::BoxListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the supplied boxes in a pipeline. Every box must exist and be editable by the current user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.boxes.batch_update_boxes(
  pipeline_key: "pipelineKey",
  body: [{
    boxKey: "boxKey"
  }]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**override_validator:** `Internal::Types::Boolean` — Override blocking box validation rules when the current user has permission.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Internal::Types::Array[Streak_crm::Types::BoxBatchUpdateBody]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Boxes::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Users
<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">get_current_user</a>() -> Streak_crm::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns information about the currently authenticated user
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_current_user
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">get_user</a>(user_key:) -> Streak_crm::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns information about a specific user by their key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_user(user_key: "userKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">update_user</a>(user_key:, request) -> Streak_crm::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a specific user by their key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update_user(user_key: "userKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**user_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**timezone_id:** `String` — IANA timezone identifier for the user, such as America/Los_Angeles.
    
</dd>
</dl>

<dl>
<dd>

**first_name:** `String` — Given name for the user.
    
</dd>
</dl>

<dl>
<dd>

**last_name:** `String` — Family name for the user.
    
</dd>
</dl>

<dl>
<dd>

**avatar_icon:** `Streak_crm::Types::ColoredIconBody` — Avatar icon for agent users.
    
</dd>
</dl>

<dl>
<dd>

**automatically_send_invoice_emails:** `Internal::Types::Boolean` — Whether invoice emails should be sent automatically.
    
</dd>
</dl>

<dl>
<dd>

**emails_to_send_invoice_to:** `Internal::Types::Array[String]` — Who should receive invoices
    
</dd>
</dl>

<dl>
<dd>

**customer_specified_invoice_data:** `String` — Custom data that should be shown on the invoice
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">get_users_on_team</a>(team_key:) -> Streak_crm::Types::UserListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns all the users on a single team including archived users, payer only users, agents, owners and regular members.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_users_on_team(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">create_agent_user</a>(team_key:, request) -> Streak_crm::Types::User</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates an agent on the team with the supplied playbook and returns its user record.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.create_agent_user(
  team_key: "teamKey",
  name: "name",
  playbook: "playbook"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Display name to assign to the new agent user.
    
</dd>
</dl>

<dl>
<dd>

**playbook:** `String` — Markdown playbook that controls the new agent user's behavior.
    
</dd>
</dl>

<dl>
<dd>

**assignment_mode:** `String` — MANUAL: Streak never assigns the agent. AUTOMATIC: Streak assigns the agent to every new box created in a pipeline the agent has access to. Boxes created by CSV or bulk import are excluded. Defaults to MANUAL when omitted.
    
</dd>
</dl>

<dl>
<dd>

**status:** `String` — Current status of the agent. Only ACTIVE agents run and may be auto-assigned to new boxes. Defaults to ACTIVE when omitted.
    
</dd>
</dl>

<dl>
<dd>

**avatar_icon:** `Streak_crm::Types::ColoredIconBody` — Avatar icon for the new agent user.
    
</dd>
</dl>

<dl>
<dd>

**triggers:** `Internal::Types::Array[Streak_crm::Types::AgentTriggerBody]` — What makes the agent run. When several triggers match one event, the agent runs once. Defaults to BOX_UPDATED and MENTIONED_IN_COMMENT when omitted, and must include both otherwise.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">get_user_settings</a>() -> Streak_crm::Types::UserSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the authenticated user's settings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.get_user_settings
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.users.<a href="/lib/streak_crm/users/client.rb">update_user_settings</a>(request) -> Streak_crm::Types::UserSettings</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the supplied settings fields. Omitted fields remain unchanged. Specifying an individual field as null resets it to its default value.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.users.update_user_settings
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**streak_it:** `Internal::Types::Boolean` — Show the Add To Box button on Gmail thread rows.
    
</dd>
</dl>

<dl>
<dd>

**list_indicator_type:** `Internal::Types::Array[Streak_crm::Types::ListIndicator]` — Information shown in the box indicator on Gmail thread rows.
    
</dd>
</dl>

<dl>
<dd>

**pixel_tracking_default_on:** `Internal::Types::Boolean` — Turn on email tracking by default for new emails.
    
</dd>
</dl>

<dl>
<dd>

**snippet_auto_complete:** `Internal::Types::Boolean` — Autocomplete snippets in compose.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_shared:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when a pipeline is shared with the user.
    
</dd>
</dl>

<dl>
<dd>

**followed_box:** `Internal::Types::Boolean` — Notify about changes to boxes the user follows or is assigned to. When false, all followedBox* notifications are off.
    
</dd>
</dl>

<dl>
<dd>

**followed_box_stage_change:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when a followed box changes stage. Ignored while followedBox is false.
    
</dd>
</dl>

<dl>
<dd>

**followed_box_new_comment:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify about new comments on followed boxes. Ignored while followedBox is false.
    
</dd>
</dl>

<dl>
<dd>

**followed_assigned_to_me:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when a box or task is assigned to the user. Ignored while followedBox is false.
    
</dd>
</dl>

<dl>
<dd>

**followed_assigned_to_self:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when the user assigns a box or task to themselves. Ignored while followedBox is false.
    
</dd>
</dl>

<dl>
<dd>

**followed_box_data_change:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify about data changes on followed boxes. Ignored while followedBox is false.
    
</dd>
</dl>

<dl>
<dd>

**any_box:** `Internal::Types::Boolean` — Notify about changes to all other boxes the user can access. When false, all anyBox* notifications are off.
    
</dd>
</dl>

<dl>
<dd>

**any_box_stage_change:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when any box changes stage. Ignored while anyBox is false.
    
</dd>
</dl>

<dl>
<dd>

**any_box_new_comment:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify about new comments on any box. Ignored while anyBox is false.
    
</dd>
</dl>

<dl>
<dd>

**any_box_data_change:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify about data changes on any box. Ignored while anyBox is false.
    
</dd>
</dl>

<dl>
<dd>

**new_box:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when a new box is created.
    
</dd>
</dl>

<dl>
<dd>

**tasks:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when tasks are due.
    
</dd>
</dl>

<dl>
<dd>

**tasks_completed:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when others complete tasks the user created.
    
</dd>
</dl>

<dl>
<dd>

**meetings:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify about new call logs and meeting notes.
    
</dd>
</dl>

<dl>
<dd>

**import_job_status:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify when a pipeline import completes.
    
</dd>
</dl>

<dl>
<dd>

**first_tracked_thread_read:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify the first time a tracked email is read.
    
</dd>
</dl>

<dl>
<dd>

**first_tracked_thread_click:** `Internal::Types::Array[Streak_crm::Types::NotificationChannel]` — Notify the first time a tracked email is clicked.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Users::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Agents
<details><summary><code>client.agents.<a href="/lib/streak_crm/agents/client.rb">get_agent_sessions</a>(agent_user_key:) -> Streak_crm::Types::AgentSessionList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists the agent's sessions a page at a time. Pass the returned nextCursor or previousCursor as cursor to get the next or previous page with the same direction and trigger kinds. A cursor can't be combined with start, direction, or triggerKinds.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.agents.get_agent_sessions(
  agent_user_key: "agentUserKey",
  start: 1646870400000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**agent_user_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**direction:** `Streak_crm::Agents::Types::GetAgentSessionsRequestDirection` — older lists newest first. newer lists oldest first.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Integer` — Where the first page starts, in epoch milliseconds: sessions that started before it when paging older, at or after it when paging newer. Without it, paging older starts at the newest session and paging newer at the oldest.
    
</dd>
</dl>

<dl>
<dd>

**trigger_kinds:** `String` — Lists sessions with at least one invocation matching any of the supplied trigger kinds. Pass a comma-separated list such as SCHEDULE,WEBHOOK or a JSON array such as ["SCHEDULE","WEBHOOK"].
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor returned by the previous response. Omit or leave empty to start from the beginning.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return. Defaults to 100. Values above 500 are capped.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Agents::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/lib/streak_crm/agents/client.rb">get_session</a>(session_id:) -> Streak_crm::Types::AgentSessionDetail</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the session summary, changes, invocation inputs and transcript. Requires read access to the agent and every box referenced by its invocations.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.agents.get_session(session_id: "sessionId")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**session_id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Agents::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.agents.<a href="/lib/streak_crm/agents/client.rb">get_team_agent_stats</a>(team_key:) -> Streak_crm::Types::AgentStatsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns each agent's assigned box count, session counts for the past seven days and latest session start across all time.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.agents.get_team_agent_stats(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Agents::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Comments
<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">get_comments</a>(box_key:) -> Streak_crm::Types::CommentListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists comments on a box
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.get_comments(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">create_comment</a>(box_key:, request) -> Streak_crm::Types::Comment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a comment on a box
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.create_comment(
  box_key: "boxKey",
  message: "message"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `String` — Comment text.
    
</dd>
</dl>

<dl>
<dd>

**mentions:** `Internal::Types::Array[Streak_crm::Types::CommentMentionBody]` — Mention ranges in the comment text.
    
</dd>
</dl>

<dl>
<dd>

**parent:** `String` — Parent comment key when creating a reply.
    
</dd>
</dl>

<dl>
<dd>

**search_for_at_mentions:** `Internal::Types::Boolean` — Whether to scan the comment text for unstructured @mentions of users display name, first name or email address.
    
</dd>
</dl>

<dl>
<dd>

**disable_notifications:** `Internal::Types::Boolean` — When true, disables notifications to following and assigned users of the box, only users explicitly @mentioned in this comment are notified.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">get_comment</a>(comment_key:) -> Streak_crm::Types::Comment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a comment by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.get_comment(comment_key: "commentKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**comment_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">update_comment</a>(comment_key:, request) -> Streak_crm::Types::Comment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a comment by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.update_comment(comment_key: "commentKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**comment_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**message:** `String` — New comment text. Omit this field to keep the existing comment text unchanged.
    
</dd>
</dl>

<dl>
<dd>

**mentions:** `Internal::Types::Array[Streak_crm::Types::CommentMentionBody]` — New mention ranges for the comment text. Omit this field to keep existing mentions unchanged.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">delete_comment</a>(comment_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a comment by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.delete_comment(comment_key: "commentKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**comment_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">react_to_comment</a>(comment_key:, request) -> Streak_crm::Types::Comment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Adds an emoji reaction to a comment
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.react_to_comment(
  comment_key: "commentKey",
  emoji: "emoji"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**comment_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::CommentReactionBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.comments.<a href="/lib/streak_crm/comments/client.rb">unreact_to_comment</a>(comment_key:, request) -> Streak_crm::Types::Comment</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Removes an emoji reaction from a comment
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.comments.unreact_to_comment(
  comment_key: "commentKey",
  emoji: "emoji"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**comment_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::CommentReactionBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Comments::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Meetings
<details><summary><code>client.meetings.<a href="/lib/streak_crm/meetings/client.rb">get_meetings</a>(box_key:) -> Streak_crm::Types::MeetingListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists meetings and call logs on a box
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.meetings.get_meetings(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Meetings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.meetings.<a href="/lib/streak_crm/meetings/client.rb">create_meeting</a>(box_key:, request) -> Streak_crm::Types::Meeting</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a meeting or call log on a box
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.meetings.create_meeting(
  box_key: "boxKey",
  meeting_type: "CALL_LOG",
  start_timestamp: 1646870400000
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**meeting_type:** `Streak_crm::Types::MeetingType` — Meeting type.
    
</dd>
</dl>

<dl>
<dd>

**start_timestamp:** `Integer` — Meeting start timestamp, in epoch milliseconds.
    
</dd>
</dl>

<dl>
<dd>

**duration:** `Integer` — Meeting duration in milliseconds.
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` — Meeting notes.
    
</dd>
</dl>

<dl>
<dd>

**task_keys:** `Internal::Types::Array[String]` — Task keys associated with this meeting.
    
</dd>
</dl>

<dl>
<dd>

**is_draft:** `Internal::Types::Boolean` — Whether this meeting is a draft.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Meetings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.meetings.<a href="/lib/streak_crm/meetings/client.rb">get_meeting</a>(meeting_key:) -> Streak_crm::Types::Meeting</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a meeting or call log by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.meetings.get_meeting(meeting_key: "meetingKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**meeting_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Meetings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.meetings.<a href="/lib/streak_crm/meetings/client.rb">update_meeting</a>(meeting_key:, request) -> Streak_crm::Types::Meeting</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a meeting or call log by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.meetings.update_meeting(meeting_key: "meetingKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**meeting_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**meeting_type:** `String` — New meeting type. Omit this field to keep the existing meeting type unchanged.
    
</dd>
</dl>

<dl>
<dd>

**start_timestamp:** `Integer` — New meeting start timestamp, in epoch milliseconds. Omit this field to keep the existing start time unchanged.
    
</dd>
</dl>

<dl>
<dd>

**duration:** `Integer` — New meeting duration in milliseconds. Omit this field to keep the existing duration unchanged.
    
</dd>
</dl>

<dl>
<dd>

**notes:** `String` — New meeting notes. Omit this field to keep the existing notes unchanged.
    
</dd>
</dl>

<dl>
<dd>

**is_draft:** `Internal::Types::Boolean` — Whether to publish a draft meeting. Omit this field to keep the existing draft state unchanged.
    
</dd>
</dl>

<dl>
<dd>

**task_keys:** `Internal::Types::Array[String]` — Replacement task keys associated with this meeting. Omit this field to keep existing task keys unchanged.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Meetings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.meetings.<a href="/lib/streak_crm/meetings/client.rb">delete_meeting</a>(meeting_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a meeting or call log by key
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.meetings.delete_meeting(meeting_key: "meetingKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**meeting_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Meetings::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Tasks
<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">get_tasks_for_box</a>(box_key:) -> Streak_crm::Types::TaskListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists tasks on a box, ordered by creation date.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.get_tasks_for_box(box_key: "boxKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` — Key for the box whose tasks should be listed.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return. Maximum: 1000
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">create_task</a>(box_key:, request) -> Streak_crm::Types::Task</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a task on a box.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.create_task(
  box_key: "boxKey",
  text: "text"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**box_key:** `String` — Key for the box to create the task on.
    
</dd>
</dl>

<dl>
<dd>

**text:** `String` — Task text.
    
</dd>
</dl>

<dl>
<dd>

**due_date:** `Integer` — Task due date, in epoch milliseconds. Use -1 to create a task with no due date.
    
</dd>
</dl>

<dl>
<dd>

**assigned_to:** `Internal::Types::Array[Streak_crm::Types::AssigneeInput]` — Users to assign to this task, each identified by userKey or email. Omit to assign the creator. Send [] to create an unassigned task.
    
</dd>
</dl>

<dl>
<dd>

**meeting_key:** `String` — Key for the meeting this task belongs to, when any.
    
</dd>
</dl>

<dl>
<dd>

**is_draft:** `Internal::Types::Boolean` — Whether to create this task as a draft. Draft tasks do not send notifications or webhooks.
    
</dd>
</dl>

<dl>
<dd>

**team_contact_key:** `String` — Key for the contact used to infer suggested task actions.
    
</dd>
</dl>

<dl>
<dd>

**draft:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">get_assigned_tasks</a>() -> Streak_crm::Types::TaskListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists tasks across all pipelines and boxes. By default, returns incomplete tasks assigned to the current user before tomorrow in the user's timezone, which includes today's and overdue tasks. Use userKeys, pipelineKey, includeCompleted, direction, limit, and sortOrder to page through other agenda slices.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.get_assigned_tasks
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**direction:** `String` — Agenda direction. Accepted values are desc, past, asc, and future. Defaults to desc.
    
</dd>
</dl>

<dl>
<dd>

**include_completed:** `Internal::Types::Boolean` — Whether completed tasks should be included in the returned agenda.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of tasks to return per assigned user.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_key:** `String` — Key for the pipeline to filter tasks to. Omit to search across all visible pipelines.
    
</dd>
</dl>

<dl>
<dd>

**sort_order:** `String` — Opaque 30-digit sort cursor returned as task.sortOrder. Omit to use tomorrow at local midnight as the cursor boundary.
    
</dd>
</dl>

<dl>
<dd>

**user_keys:** `Internal::Types::Array[String]` — User keys whose assigned tasks should be returned. Omit to return tasks assigned to the current user.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">get_task</a>(task_key:) -> Streak_crm::Types::Task</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a single task by key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.get_task(task_key: "taskKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_key:** `String` — Key for the task to return.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">update_task</a>(task_key:, request) -> Streak_crm::Types::Task</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a task by key. Omitted body fields are left unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.update_task(task_key: "taskKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_key:** `String` — Key for the task to update.
    
</dd>
</dl>

<dl>
<dd>

**text:** `String` — New task text. Omit this field to keep existing text unchanged.
    
</dd>
</dl>

<dl>
<dd>

**due_date:** `Integer` — New task due date, in epoch milliseconds. Use -1 to clear the due date.
    
</dd>
</dl>

<dl>
<dd>

**status:** `String` — New task completion status. Omit this field to keep existing status unchanged.
    
</dd>
</dl>

<dl>
<dd>

**assigned_to:** `Internal::Types::Array[Streak_crm::Types::AssigneeInput]` — Replaces all task assignees. Identify each user by userKey or email. Send [] to remove all assignees. Omit to keep current assignees.
    
</dd>
</dl>

<dl>
<dd>

**meeting_key:** `String` — Key for the meeting this task belongs to. Omit this field to keep existing meeting unchanged.
    
</dd>
</dl>

<dl>
<dd>

**is_draft:** `Internal::Types::Boolean` — Whether to publish a draft task. Omit this field to keep existing draft state unchanged.
    
</dd>
</dl>

<dl>
<dd>

**draft:** `Internal::Types::Boolean` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.tasks.<a href="/lib/streak_crm/tasks/client.rb">delete_task</a>(task_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a task by key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.tasks.delete_task(task_key: "taskKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**task_key:** `String` — Key for the task to delete.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Tasks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Contacts
<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">get_contacts</a>(request) -> Internal::Types::Hash[String, Streak_crm::Types::Contact]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns accessible contacts indexed by their requested keys. Missing and inaccessible contacts are omitted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.get_contacts(request: ["string"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">get_contact</a>(contact_key:) -> Streak_crm::Types::Contact</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns an accessible contact by key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.get_contact(contact_key: "contactKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contact_key:** `String` — Key of the contact.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">update_contact</a>(contact_key:, request) -> Streak_crm::Types::Contact</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Applies supplied changes. Null or omitted fields remain unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.update_contact(contact_key: "contactKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contact_key:** `String` — Key of the contact.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `String` — New given name; an empty string clears it if another identifier remains.
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `String` — New family name; an empty string clears it if another identifier remains.
    
</dd>
</dl>

<dl>
<dd>

**title:** `String` — New job title; an empty string clears it.
    
</dd>
</dl>

<dl>
<dd>

**other:** `String` — New notes; an empty string clears them.
    
</dd>
</dl>

<dl>
<dd>

**email_addresses:** `Internal::Types::Array[String]` — Replacement email addresses; a contact must retain an email address or a name.
    
</dd>
</dl>

<dl>
<dd>

**phone_numbers:** `Internal::Types::Array[String]` — Replacement phone numbers. Empty entries are removed.
    
</dd>
</dl>

<dl>
<dd>

**addresses:** `Internal::Types::Array[String]` — Replacement postal addresses. Empty entries are removed.
    
</dd>
</dl>

<dl>
<dd>

**domains:** `Internal::Types::Array[String]` — Replacement website domains.
    
</dd>
</dl>

<dl>
<dd>

**twitter_handle:** `String` — Replacement Twitter handle.
    
</dd>
</dl>

<dl>
<dd>

**facebook_handle:** `String` — Replacement Facebook handle.
    
</dd>
</dl>

<dl>
<dd>

**linkedin_handle:** `String` — Replacement LinkedIn handle.
    
</dd>
</dl>

<dl>
<dd>

**instagram_handle:** `String` — Replacement Instagram handle.
    
</dd>
</dl>

<dl>
<dd>

**photo_url:** `String` — Replacement photo URL.
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Hash[String, String]` — Custom-field values to merge by field key. Null entries are ignored; an empty map leaves existing fields unchanged.
    
</dd>
</dl>

<dl>
<dd>

**contact_links:** `Internal::Types::Array[Streak_crm::Types::ContactLinkInput]` — Replacement links to contacts; an empty list removes the links.
    
</dd>
</dl>

<dl>
<dd>

**org_links:** `Internal::Types::Array[Streak_crm::Types::OrganizationLinkInput]` — Replacement links to organizations; an empty list removes the links.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">delete_contact</a>(contact_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a contact and schedules cleanup of its links. A missing contact returns 404.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.delete_contact(contact_key: "contactKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**contact_key:** `String` — Key of the contact.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">list_contacts</a>(team_key:) -> Streak_crm::Types::ContactPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists contacts in stable order. Pass the returned cursor to continue; keep the same after filter across pages. A full last page may be followed by an empty page.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.list_contacts(
  team_key: "teamKey",
  after: 1646870400
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key of the team.
    
</dd>
</dl>

<dl>
<dd>

**after:** `Integer` — Include contacts last saved at or after this epoch-seconds timestamp.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor returned by the previous response. Omit or leave empty to start from the beginning.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return. Defaults to 100. Values above 1000 are capped.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">create_contact</a>(team_key:, request) -> Streak_crm::Types::Contact</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a contact from its basic details. Links and custom fields require a subsequent update.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.create_contact(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key of the team.
    
</dd>
</dl>

<dl>
<dd>

**get_if_existing:** `Internal::Types::Boolean` — Return an existing email match instead of creating a contact. When getIfExisting=true, an email match is returned without merging new values.
    
</dd>
</dl>

<dl>
<dd>

**given_name:** `String` — Given name.
    
</dd>
</dl>

<dl>
<dd>

**family_name:** `String` — Family name.
    
</dd>
</dl>

<dl>
<dd>

**title:** `String` — Job title.
    
</dd>
</dl>

<dl>
<dd>

**other:** `String` — Additional notes about the contact.
    
</dd>
</dl>

<dl>
<dd>

**email_addresses:** `Internal::Types::Array[String]` — Email addresses for the contact.
    
</dd>
</dl>

<dl>
<dd>

**phone_numbers:** `Internal::Types::Array[String]` — Phone numbers for the contact.
    
</dd>
</dl>

<dl>
<dd>

**addresses:** `Internal::Types::Array[String]` — Postal addresses for the contact.
    
</dd>
</dl>

<dl>
<dd>

**domains:** `Internal::Types::Array[String]` — Website domains associated with the contact.
    
</dd>
</dl>

<dl>
<dd>

**twitter_handle:** `String` — Twitter handle.
    
</dd>
</dl>

<dl>
<dd>

**facebook_handle:** `String` — Facebook handle.
    
</dd>
</dl>

<dl>
<dd>

**linkedin_handle:** `String` — LinkedIn handle.
    
</dd>
</dl>

<dl>
<dd>

**instagram_handle:** `String` — Instagram handle.
    
</dd>
</dl>

<dl>
<dd>

**photo_url:** `String` — URL for the contact's photo.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">list_contact_fields</a>(team_key:) -> Internal::Types::Hash[String, Streak_crm::Types::TeamField]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the team's custom contact field definitions, indexed by field key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.list_contact_fields(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">create_contact_field</a>(team_key:, request) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a custom contact field for a team and assigns its field key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.create_contact_field(
  team_key: "teamKey",
  name: "name",
  type: "TEXT_INPUT"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">get_contact_field</a>(team_key:, field_key:) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns one custom contact field definition for a team.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.get_contact_field(
  team_key: "teamKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">update_contact_field</a>(team_key:, field_key:, request) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replaces a custom contact field definition. Omitted optional properties are cleared.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.update_contact_field(
  team_key: "teamKey",
  field_key: "fieldKey",
  name: "name",
  type: "TEXT_INPUT"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">delete_contact_field</a>(team_key:, field_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a custom contact field definition and schedules its stored values for removal.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.delete_contact_field(
  team_key: "teamKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.contacts.<a href="/lib/streak_crm/contacts/client.rb">update_contact_field_value</a>(team_key:, contact_key:, field_key:, request) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets one custom text field value on a contact. An empty string clears its text.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.contacts.update_contact_field_value(
  team_key: "teamKey",
  contact_key: "contactKey",
  field_key: "fieldKey",
  value: "value"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**contact_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldValueUpdateBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Contacts::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Organizations
<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">get_organizations</a>(request) -> Internal::Types::Hash[String, Streak_crm::Types::Organization]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns organizations keyed by their organization keys. Missing and inaccessible organizations are omitted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.get_organizations(request: ["string"])
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Internal::Types::Array[String]` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">get_organization</a>(organization_key:) -> Streak_crm::Types::Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns an organization accessible to the current user, including custom fields and relationships.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.get_organization(organization_key: "organizationKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_key:** `String` — Key of the organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">update_organization</a>(organization_key:, request) -> Streak_crm::Types::Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates an organization. Omitted and null properties are unchanged. Supplied lists replace existing lists, subject to field validation.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.update_organization(organization_key: "organizationKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_key:** `String` — Key of the organization.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Replacement organization name. A name or domain must remain after the update.
    
</dd>
</dl>

<dl>
<dd>

**other:** `String` — Replacement notes. An empty string clears the notes.
    
</dd>
</dl>

<dl>
<dd>

**domains:** `Internal::Types::Array[String]` — Replacement domains, with the primary domain first. An empty list clears domains if a name remains.
    
</dd>
</dl>

<dl>
<dd>

**industry:** `String` — Replacement industry.
    
</dd>
</dl>

<dl>
<dd>

**phone_numbers:** `Internal::Types::Array[String]` — Replacement phone numbers. An empty list clears existing phone numbers.
    
</dd>
</dl>

<dl>
<dd>

**addresses:** `Internal::Types::Array[String]` — Replacement postal addresses. An empty list clears existing addresses.
    
</dd>
</dl>

<dl>
<dd>

**employee_count:** `String` — Replacement company size as text, including employee-count ranges.
    
</dd>
</dl>

<dl>
<dd>

**logo_url:** `String` — Replacement organization logo URL.
    
</dd>
</dl>

<dl>
<dd>

**twitter_handle:** `String` — Replacement Twitter profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**facebook_handle:** `String` — Replacement Facebook profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**linkedin_handle:** `String` — Replacement LinkedIn profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**instagram_handle:** `String` — Replacement Instagram profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**contact_links:** `Internal::Types::Array[Streak_crm::Types::ContactLinkInput]` — Replacement contact relationships. An empty list removes existing relationships.
    
</dd>
</dl>

<dl>
<dd>

**org_links:** `Internal::Types::Array[Streak_crm::Types::OrganizationLinkInput]` — Replacement organization relationships. An empty list removes existing relationships.
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Hash[String, String]` — Custom field values to change, keyed by field ID. Omitted keys and null values are unchanged; an empty object makes no changes.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">delete_organization</a>(organization_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an organization and schedules removal of its relationships and box links.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.delete_organization(organization_key: "organizationKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**organization_key:** `String` — Key of the organization.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">list_organizations</a>(team_key:) -> Streak_crm::Types::OrganizationPage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns organizations in a team, ordered by key. Pass the returned cursor to retrieve the next page.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.list_organizations(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key of the team.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String` — Cursor returned by the previous response. Omit or leave empty to start from the beginning.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Maximum number of results to return. Defaults to 100. Values above 1000 are capped.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">create_organization</a>(team_key:, request) -> Streak_crm::Types::Organization</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates an organization in a team. Available enrichment data may fill missing details. Provide a name or at least one domain. Set custom fields and relationships in a subsequent update.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.create_organization(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key of the team.
    
</dd>
</dl>

<dl>
<dd>

**get_if_existing:** `Internal::Types::Boolean` — Return an existing organization matching a supplied domain instead of creating another organization. The supplied values are not merged into the existing organization.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Organization name.
    
</dd>
</dl>

<dl>
<dd>

**other:** `String` — Freeform notes about the organization.
    
</dd>
</dl>

<dl>
<dd>

**domains:** `Internal::Types::Array[String]` — Website domains for the organization, with the primary domain first.
    
</dd>
</dl>

<dl>
<dd>

**industry:** `String` — Industry of the organization.
    
</dd>
</dl>

<dl>
<dd>

**phone_numbers:** `Internal::Types::Array[String]` — Phone numbers for the organization.
    
</dd>
</dl>

<dl>
<dd>

**addresses:** `Internal::Types::Array[String]` — Postal addresses for the organization.
    
</dd>
</dl>

<dl>
<dd>

**employee_count:** `String` — Company size as text, which can include an employee-count range.
    
</dd>
</dl>

<dl>
<dd>

**logo_url:** `String` — URL of the organization's logo.
    
</dd>
</dl>

<dl>
<dd>

**twitter_handle:** `String` — Twitter profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**facebook_handle:** `String` — Facebook profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**linkedin_handle:** `String` — LinkedIn profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**instagram_handle:** `String` — Instagram profile handle or URL.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">list_organization_fields</a>(team_key:) -> Internal::Types::Hash[String, Streak_crm::Types::TeamField]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the team's custom organization field definitions, indexed by field key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.list_organization_fields(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">create_organization_field</a>(team_key:, request) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a custom organization field for a team and assigns its field key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.create_organization_field(
  team_key: "teamKey",
  name: "name",
  type: "TEXT_INPUT"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">get_organization_field</a>(team_key:, field_key:) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns one custom organization field definition for a team.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.get_organization_field(
  team_key: "teamKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">update_organization_field</a>(team_key:, field_key:, request) -> Streak_crm::Types::TeamField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Replaces a custom organization field definition. Omitted optional properties are cleared.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.update_organization_field(
  team_key: "teamKey",
  field_key: "fieldKey",
  name: "name",
  type: "TEXT_INPUT"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">delete_organization_field</a>(team_key:, field_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a custom organization field definition and schedules its stored values for removal.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.delete_organization_field(
  team_key: "teamKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.organizations.<a href="/lib/streak_crm/organizations/client.rb">update_organization_field_value</a>(team_key:, organization_key:, field_key:, request) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sets one custom text field value on an organization. An empty string clears its text.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.organizations.update_organization_field_value(
  team_key: "teamKey",
  organization_key: "organizationKey",
  field_key: "fieldKey",
  value: "value"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**organization_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::DirectoryFieldValueUpdateBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Organizations::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Pipelines
<details><summary><code>client.pipelines.<a href="/lib/streak_crm/pipelines/client.rb">list_pipelines</a>() -> Streak_crm::Types::PipelineListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists pipelines accessible to the current user.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.list_pipelines
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**sort_by:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.<a href="/lib/streak_crm/pipelines/client.rb">create_pipeline</a>(request) -> Streak_crm::Types::Pipeline</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a basic pipeline.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.create_pipeline(
  name: "name",
  team_key: "teamKey",
  stages: ["stages"]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` — Pipeline name.
    
</dd>
</dl>

<dl>
<dd>

**team_key:** `String` — Key for the team that will own the pipeline.
    
</dd>
</dl>

<dl>
<dd>

**stages:** `Internal::Types::Array[String]` — Stage names in display order.
    
</dd>
</dl>

<dl>
<dd>

**icon:** `String` — Pipeline icon name.
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` — Pipeline description.
    
</dd>
</dl>

<dl>
<dd>

**template_type:** `String` — Template identifier associated with the pipeline.
    
</dd>
</dl>

<dl>
<dd>

**fields:** `Internal::Types::Array[Streak_crm::Types::PipelineFieldCreate]` — Fields to create in the pipeline.
    
</dd>
</dl>

<dl>
<dd>

**default_permission_set_name:** `String` — Default permission set for users without an explicit assignment.
    
</dd>
</dl>

<dl>
<dd>

**sharing_restricted_to_team:** `Internal::Types::Boolean` — Whether sharing is restricted to members of the owning team.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.<a href="/lib/streak_crm/pipelines/client.rb">get_pipeline</a>(pipeline_key:) -> Streak_crm::Types::Pipeline</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a pipeline by key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.get_pipeline(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.<a href="/lib/streak_crm/pipelines/client.rb">update_pipeline</a>(pipeline_key:, request) -> Streak_crm::Types::Pipeline</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the supplied Pipeline fields. Omitted fields remain unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.update_pipeline(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**team_key:** `String` — New team key. Omit to keep the current team.
    
</dd>
</dl>

<dl>
<dd>

**icon:** `String` — New icon. Omit to keep the current icon.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — New name. Omit to keep the current name.
    
</dd>
</dl>

<dl>
<dd>

**description:** `String` — New description. Omit to keep the current description.
    
</dd>
</dl>

<dl>
<dd>

**sharing_restricted_to_team:** `Internal::Types::Boolean` — New team sharing restriction. Omit to keep the current value.
    
</dd>
</dl>

<dl>
<dd>

**stage_order:** `Internal::Types::Array[String]` — Complete stage order. Omit to keep the current order; an empty list is invalid.
    
</dd>
</dl>

<dl>
<dd>

**stage_color_theme:** `String` — New stage color theme. Omit to keep the current theme.
    
</dd>
</dl>

<dl>
<dd>

**custom_permission_sets:** `Internal::Types::Hash[String, Streak_crm::Types::PipelinePermissionSetInput]` — Replacement custom permission sets. Omit to keep existing sets.
    
</dd>
</dl>

<dl>
<dd>

**default_permission_set_name:** `String` — New default permission set. Omit to keep the current value.
    
</dd>
</dl>

<dl>
<dd>

**acl_entries:** `Internal::Types::Array[Streak_crm::Types::PipelineSharingEntryInput]` — Replacement sharing entries. Omit to keep existing sharing; an empty list is invalid.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.<a href="/lib/streak_crm/pipelines/client.rb">delete_pipeline</a>(pipeline_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an empty pipeline.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.delete_pipeline(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Snippets
<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">list_pipeline_snippets</a>(pipeline_key:) -> Streak_crm::Types::SnippetListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists the reusable email templates shared with one pipeline, newest first. Use this to find a team's standard replies, such as a sales follow-up or a candidate invitation. Personal snippets and templates from other pipelines are excluded. Results include the original email body. Use limit to keep responses small. Start at page 0 and increment page with the same limit while hasNextPage is true. Omitting limit returns every match.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.list_pipeline_snippets(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` — Key of the pipeline whose shared templates to list.
    
</dd>
</dl>

<dl>
<dd>

**include_template:** `Internal::Types::Boolean` — Include the template for each snippet by default. Set to false for a smaller response that still includes the original subject and snippetText.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">list_snippets</a>() -> Streak_crm::Types::SnippetListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Finds reusable Gmail templates in the user's personal snippets and pipelines they can access. Search by name, shortcut or a phrase from the email. Name and shortcut matches come first, then subject matches, then body matches. Use the returned key to read, edit or delete a snippet. Use limit to keep responses small. Start at page 0 and increment page with the same limit while hasNextPage is true. Omitting limit returns every match.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.list_snippets
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**include_template:** `Internal::Types::Boolean` — Include the template for each snippet by default. Set to false for a smaller response that still includes the original subject and snippetText.
    
</dd>
</dl>

<dl>
<dd>

**query:** `String` — Case-insensitive text to find in names, shortcuts, subjects or visible email text. Omit to list snippets newest first.
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">create_snippet</a>(request) -> Streak_crm::Types::Snippet</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Saves a reusable email template for Gmail, such as a follow-up or introduction. Give it a name so the user can find it, and optionally a shortcut to insert it while composing. The subject and body can contain variables for personalization. Omit pipelineKey for a personal snippet or supply it to share with that pipeline. Each call creates a separate template and sends no email.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.create_snippet(snippet_name: "snippetName")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**snippet_name:** `String` — Snippet name; must be nonblank and at most 499 characters.
    
</dd>
</dl>

<dl>
<dd>

**snippet_text:** `String` — Template body. Use {{contact_givenName|there}} to greet a recipient by first name, falling back to 'there'.
    
</dd>
</dl>

<dl>
<dd>

**snippet_type:** `String` — Use TEXT for plain text or HTML for markup. Defaults to HTML.
    
</dd>
</dl>

<dl>
<dd>

**subject:** `String` — Optional email subject.
    
</dd>
</dl>

<dl>
<dd>

**snippet_key_shortcut:** `String` — Shortcut to type in Gmail to insert this template. Cannot start with + or @.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_key:** `String` — Pipeline to share the snippet with; omit to create a personal snippet.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">get_snippet</a>(snippet_key:) -> Streak_crm::Types::Snippet</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Reads a saved Gmail template. Use template.bodyText to read the message, template.bodyHtml for a formatted draft and snippetText to edit the saved body in its original format. Check template.variables for placeholders to fill when drafting. For example, in 'Hi {{contact_givenName|there}}', use the contact's first name if known or 'there' otherwise. Reading a snippet leaves the placeholders intact and sends no email.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.get_snippet(snippet_key: "snippetKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**snippet_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">update_snippet</a>(snippet_key:, request) -> Streak_crm::Types::Snippet</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Edits a saved Gmail template for future use. Changes to a shared snippet affect everyone using it in the pipeline. Omitted or null fields keep their values. To edit the body, read the snippet first and replace snippetText in its existing format. To share it, set partOfPipeline to true and supply pipelineKey. To make it personal, set partOfPipeline to false and omit pipelineKey. Changing sharing can change the snippet key. Use the key in the response for subsequent calls.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.update_snippet(snippet_key: "snippetKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**snippet_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**snippet_name:** `String` — New name; must be nonblank and at most 499 characters.
    
</dd>
</dl>

<dl>
<dd>

**snippet_text:** `String` — Entire replacement body in the existing snippetType format. An empty string clears it.
    
</dd>
</dl>

<dl>
<dd>

**subject:** `String` — New email subject; an empty string clears the subject.
    
</dd>
</dl>

<dl>
<dd>

**snippet_key_shortcut:** `String` — New Gmail shortcut. Cannot start with + or @. An empty string removes it.
    
</dd>
</dl>

<dl>
<dd>

**pipeline_key:** `String` — Destination pipeline. Sharing a personal snippet also requires partOfPipeline to be true.
    
</dd>
</dl>

<dl>
<dd>

**part_of_pipeline:** `Internal::Types::Boolean` — False makes a shared snippet personal and requires pipelineKey to be omitted or null. True requires pipelineKey.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.snippets.<a href="/lib/streak_crm/snippets/client.rb">delete_snippet</a>(snippet_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a saved email template the user can edit. Deleting a shared snippet removes it for everyone who uses it in that pipeline. To keep the template for personal use, change its sharing instead. Deleting a snippet leaves previously sent emails intact.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.snippets.delete_snippet(snippet_key: "snippetKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**snippet_key:** `String` — Key of the saved template to delete.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Snippets::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Webhooks
<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">get_web_hooks_for_pipeline</a>(pipeline_key:) -> Streak_crm::Types::WebHookListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists accessible subscriptions, newest first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.get_web_hooks_for_pipeline(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">create_web_hook_for_pipeline</a>(pipeline_key:, request) -> Streak_crm::Types::WebHook</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Subscribes to a pipeline event. A body scope that conflicts with the URL returns 400.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.create_web_hook_for_pipeline(
  pipeline_key: "pipelineKey",
  event: "BOX_CREATE",
  target_url: "targetUrl"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::WebHookCreateBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">get_web_hooks_for_team</a>(team_key:) -> Streak_crm::Types::WebHookListResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists accessible subscriptions, newest first. Omit limit to return all results.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.get_web_hooks_for_team(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">create_web_hook_for_team</a>(team_key:, request) -> Streak_crm::Types::WebHook</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Subscribes to a contact or organization event. A body scope that conflicts with the URL returns 400.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.create_web_hook_for_team(
  team_key: "teamKey",
  event: "BOX_CREATE",
  target_url: "targetUrl"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::WebHookCreateBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">create_web_hook</a>(request) -> Streak_crm::Types::WebHook</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Subscribes to an event for one pipeline or team.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.create_web_hook(
  event: "BOX_CREATE",
  target_url: "targetUrl"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Streak_crm::Types::WebHookCreateBody` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">get_web_hook</a>(web_hook_key:) -> Streak_crm::Types::WebHook</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a subscription created by the authenticated user, subject to its team or pipeline permissions.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.get_web_hook(web_hook_key: "webHookKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**web_hook_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">update_web_hook</a>(web_hook_key:, request) -> Streak_crm::Types::WebHook</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the destination, token or event. Omitted and null fields remain unchanged; the scope cannot change.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.update_web_hook(web_hook_key: "webHookKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**web_hook_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**event:** `String` — New event; must remain in the same pipeline or team event family.
    
</dd>
</dl>

<dl>
<dd>

**target_url:** `String` — New nonempty URL for webhook deliveries.
    
</dd>
</dl>

<dl>
<dd>

**token:** `String` — New delivery token. An empty string replaces the existing token with an empty value.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.webhooks.<a href="/lib/streak_crm/webhooks/client.rb">delete_web_hook</a>(web_hook_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an accessible webhook subscription. A missing subscription returns 404.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.webhooks.delete_web_hook(web_hook_key: "webHookKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**web_hook_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Webhooks::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Teams
<details><summary><code>client.teams.<a href="/lib/streak_crm/teams/client.rb">create_team</a>(request) -> Streak_crm::Types::Team</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a team with an initial member roster.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.teams.create_team(
  name: "name",
  members: [{}]
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**name:** `String` — Display name for the new team.
    
</dd>
</dl>

<dl>
<dd>

**members:** `Internal::Types::Array[Streak_crm::Types::TeamMemberCreate]` — Initial team members. The authenticated creator must be included.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Teams::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.teams.<a href="/lib/streak_crm/teams/client.rb">get_team</a>(team_key:) -> Streak_crm::Types::Team</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a team by key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.teams.get_team(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key for the team to return.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Teams::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.teams.<a href="/lib/streak_crm/teams/client.rb">update_team</a>(team_key:, request) -> Streak_crm::Types::Team</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a team by key. Omitted body fields are left unchanged.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.teams.update_team(team_key: "teamKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**team_key:** `String` — Key for the team to update.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — New display name for the team.
    
</dd>
</dl>

<dl>
<dd>

**sharing_restricted_to_team:** `Internal::Types::Boolean` — Whether sharing outside the team is restricted.
    
</dd>
</dl>

<dl>
<dd>

**api_key_creation_restricted_to_owners:** `Internal::Types::Boolean` — Whether only team owners can create API keys.
    
</dd>
</dl>

<dl>
<dd>

**mcp_access_restricted_to_owners:** `Internal::Types::Boolean` — Whether only team owners can connect to Streak through MCP.
    
</dd>
</dl>

<dl>
<dd>

**automatically_approve_join_requests:** `Internal::Types::Boolean` — Whether requests to join the team are approved automatically.
    
</dd>
</dl>

<dl>
<dd>

**automatically_send_invoice_emails:** `Internal::Types::Boolean` — Whether invoice emails are sent automatically for this team.
    
</dd>
</dl>

<dl>
<dd>

**emails_to_send_invoice_to:** `Internal::Types::Array[String]` — Complete replacement for additional invoice-recipient email addresses. Omit to leave unchanged; send an empty set to clear.
    
</dd>
</dl>

<dl>
<dd>

**members:** `Internal::Types::Array[Streak_crm::Types::TeamMemberUpdate]` — Complete replacement roster. Omit this property to leave membership unchanged.
    
</dd>
</dl>

<dl>
<dd>

**contact_org_list_permissions:** `Internal::Types::Hash[String, Streak_crm::Types::TeamBasedPermissionsUpdate]` — Permission updates keyed by system list. Omitted list entries remain unchanged.
    
</dd>
</dl>

<dl>
<dd>

**contact_settings:** `Streak_crm::Types::TeamFieldSettingsUpdate` — Complete replacement for the team's custom contact fields. Omit to leave unchanged.
    
</dd>
</dl>

<dl>
<dd>

**organization_settings:** `Streak_crm::Types::TeamFieldSettingsUpdate` — Complete replacement for the team's custom organization fields. Omit to leave unchanged.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Teams::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.teams.<a href="/lib/streak_crm/teams/client.rb">get_current_user_teams</a>() -> Streak_crm::Types::TeamListResponseWithPaging</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Lists the teams the current user belongs to, newest first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.teams.get_current_user_teams
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Integer` — Number of items to return.
    
</dd>
</dl>

<dl>
<dd>

**page:** `Integer` — Zero-based page number
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Teams::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Pipelines Fields
<details><summary><code>client.pipelines.fields.<a href="/lib/streak_crm/pipelines/fields/client.rb">list</a>(pipeline_key:) -> Internal::Types::Array[Streak_crm::Types::PipelineField]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the fields in a pipeline in their stored order.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.fields.list(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Fields::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.fields.<a href="/lib/streak_crm/pipelines/fields/client.rb">get</a>(pipeline_key:, field_key:) -> Streak_crm::Types::PipelineField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a field by its key within a pipeline.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.fields.get(
  pipeline_key: "pipelineKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Fields::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.fields.<a href="/lib/streak_crm/pipelines/fields/client.rb">update</a>(pipeline_key:, field_key:, request) -> Streak_crm::Types::PipelineField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates a field's name, default value, options, or AI settings.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.fields.update(
  pipeline_key: "pipelineKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**add_only:** `Internal::Types::Boolean` — Append dropdown or tag options while retaining existing options. Defaults to false.
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — New field name.
    
</dd>
</dl>

<dl>
<dd>

**default_value:** `String` — New default value or formula.
    
</dd>
</dl>

<dl>
<dd>

**dropdown_settings:** `Streak_crm::Types::PipelineFieldDropdownSettingsUpdate` — Dropdown options to apply.
    
</dd>
</dl>

<dl>
<dd>

**tag_settings:** `Streak_crm::Types::PipelineFieldTagSettingsUpdate` — Tag options to apply.
    
</dd>
</dl>

<dl>
<dd>

**ai_settings:** `Streak_crm::Types::PipelineFieldAiSettingsUpdate` — AI settings to update.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Fields::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.fields.<a href="/lib/streak_crm/pipelines/fields/client.rb">delete</a>(pipeline_key:, field_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes a custom field and clears the value from all the pipeline's boxes.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.fields.delete(
  pipeline_key: "pipelineKey",
  field_key: "fieldKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**field_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Fields::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.fields.<a href="/lib/streak_crm/pipelines/fields/client.rb">create</a>(pipeline_key:, request) -> Streak_crm::Types::PipelineField</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a custom field in a pipeline.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.fields.create(
  pipeline_key: "pipelineKey",
  name: "name",
  type: "TEXT_INPUT"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request:** `Streak_crm::Types::PipelineFieldCreate` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Fields::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Pipelines Stages
<details><summary><code>client.pipelines.stages.<a href="/lib/streak_crm/pipelines/stages/client.rb">list</a>(pipeline_key:) -> Internal::Types::Hash[String, Streak_crm::Types::PipelineStage]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns the pipeline's stages keyed by stage key.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.stages.list(pipeline_key: "pipelineKey")
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Stages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.stages.<a href="/lib/streak_crm/pipelines/stages/client.rb">create</a>(pipeline_key:, request) -> Streak_crm::Types::PipelineStage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Creates a stage at the end of the pipeline's stage order.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.stages.create(
  pipeline_key: "pipelineKey",
  name: "name"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Nonempty name of the new stage.
    
</dd>
</dl>

<dl>
<dd>

**color:** `Streak_crm::Types::PipelineStageColor` — Custom stage colors. Omit or set to null to use the pipeline theme.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Stages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.stages.<a href="/lib/streak_crm/pipelines/stages/client.rb">get</a>(pipeline_key:, stage_key:) -> Streak_crm::Types::PipelineStage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a stage in a pipeline.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.stages.get(
  pipeline_key: "pipelineKey",
  stage_key: "stageKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Stages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.stages.<a href="/lib/streak_crm/pipelines/stages/client.rb">update</a>(pipeline_key:, stage_key:, request) -> Streak_crm::Types::PipelineStage</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Updates the supplied stage name or colors.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.stages.update(
  pipeline_key: "pipelineKey",
  stage_key: "stageKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**name:** `String` — Nonempty new stage name.
    
</dd>
</dl>

<dl>
<dd>

**color:** `Streak_crm::Types::PipelineStageColor` — Custom stage colors. Set both foregroundColor and backgroundColor to empty strings to reset to the pipeline theme.
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Stages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.pipelines.stages.<a href="/lib/streak_crm/pipelines/stages/client.rb">delete</a>(pipeline_key:, stage_key:) -> Streak_crm::Types::OperationResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Deletes an empty stage. The final stage in a pipeline cannot be deleted.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```ruby
client.pipelines.stages.delete(
  pipeline_key: "pipelineKey",
  stage_key: "stageKey"
)
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**pipeline_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**stage_key:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**request_options:** `Streak_crm::Pipelines::Stages::RequestOptions` 
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

