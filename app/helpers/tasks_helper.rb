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
      "Baixa Prioridade"
    when 1
      "Média Prioridade"
    when 2
      "Alta Prioridade"
    else
      "Média Prioridade"
    end
  end

  def priority_options
    [
      [ "Baixa Prioridade", 0 ],
      [ "Média Prioridade", 1 ],
      [ "Alta Prioridade", 2 ]
    ]
  end

  def checked_attribute(completed)
    completed ? "checked" : ""
  end
end
