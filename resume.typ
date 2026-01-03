#import "layout_new.typ": show_resume, setup

#let resume_data=json("data.json")

#setup(
  show_resume(resume_data)
)
