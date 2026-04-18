package models

import (
	"time"

	"github.com/google/uuid"
)

type Profile struct {
	Id           uuid.UUID     `json:"id"`
	FullName     string        `json:"fullName" db:"full_name"`
	Role         string        `json:"role"`
	SelfSummary  string        `json:"selfSummary" db:"self_summary"`
	Competence   string        `json:"competence"`
	Resume       string        `json:"resume"`
	Whatsapp     string        `json:"whatsapp"`
	SocialMedia  []SocialMedia `json:"socialMedia"`
	PhotoProfile string        `json:"photoProfile" db:"photo_profile"`
	Skills       []string      `json:"skills"`
	Experience   []Experience  `json:"experience"`
}

type SocialMedia struct {
	Platform string `json:"platform"`
	Link     string `json:"link"`
}

type Experience struct {
	Company    string    `json:"company"`
	JobPositon string    `json:"jobPosition" db:"job_position"`
	JoinDate   time.Time `json:"joinDate" db:"join_date"`
	LeaveDate  time.Time `json:"leaveDate" db:"leave_date"`
	JobDesc    string    `json:"jobDesc" db:"job_desc"`
}
