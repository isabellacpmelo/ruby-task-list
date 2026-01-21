module TasksHelper
  def priority_name(priority)
    case priority
    when 0
      "low"
    when 1
      "medium"
    when 2
      "high"
    else
      "medium"
    end
  end

  def priority_label(priority)
    case priority
    when 0
      "Low Priority"
    when 1
      "Medium Priority"
    when 2
      "High Priority"
    else
      "Medium Priority"
    end
  end

  def priority_options
    [
      [ "Low Priority", 0 ],
      [ "Medium Priority", 1 ],
      [ "High Priority", 2 ]
    ]
  end

  def checked_attribute(completed)
    completed ? "checked" : ""
  end
end
