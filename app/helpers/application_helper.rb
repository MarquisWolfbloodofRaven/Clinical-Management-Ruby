module ApplicationHelper
    def status_badge_color(status)
    case status
    when 'agendada' then 'primary'
    when 'realizada' then 'success'
    when 'cancelada' then 'danger'
    else 'secondary'
    end
  end
end
