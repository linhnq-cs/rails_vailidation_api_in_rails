# frozen_string_literal: true

class Api::ValidateParameters::HomeValidator
  FIELDS_VALIDATES = {
    account_id_validate:
    {
      field: :account_id, type: Integer, opts: [
        { required: true, message: "Account id is required" }
      ]
    },
    published_account_ids_validate:
    {
      field: :published_account_ids, type: Array, opts: [
        { required: false, message: "Published account ids are optional" },
        { type: Integer }
      ]
    },
    search_criteria_validate:
    {
      field: :search_criteria, type: String, opts: [
        { required: true, message: "Search is optional" }
      ]
    },
    approved_purchasing_list_validate: {
      field: :approved_purchasing_list, type: Hash, opts: [
        { required: false },
      ], items: [
        { field: :name, type: String, opts: [
            { required: true, message: "Name is required" },
            { blank: false, message: "Name can't be blank" }
          ]
        },
        { field: :effective_date, type: Date, opts: [
            { required: true, message: "Effective date is required" },
            { blank: false, message: "Effective date can't be blank" },
            { format: "%Y-%m-%d", message: "Effective date format is invalid" }
          ]
        },
        { field: :list_type, type: String, opts: [
            { required: true, message: "List type is required" },
            { blank: false, message: "List type can't be blank" },
            { in: %w[locked priority], message: "List type must be 'locked' or 'priority'" }
          ]
        }
      ]
    }
  }.freeze

  def index
    [
       FIELDS_VALIDATES[:account_id_validate]
    ]
  end

  def create
    [
      FIELDS_VALIDATES[:published_account_ids_validate],
      FIELDS_VALIDATES[:account_id_validate],
      FIELDS_VALIDATES[:approved_purchasing_list_validate]
    ]
  end
end
