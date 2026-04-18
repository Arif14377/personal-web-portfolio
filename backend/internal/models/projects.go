package models

type Projects struct {
	ProjectTitle string   `json:"projectTitle" db:"project_title"`
	Category     string   `json:"category"`
	Summary      string   `json:"summary"`
	Issue        string   `json:"issue"`
	Solution     string   `json:"solution"`
	LinkProject  string   `json:"linkProject" db:"link_project"`
	ProjectStack []string `json:"projectStack"`
	ProjectImage []string `json:"projectImage" db:"project_image"`
}
