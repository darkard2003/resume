// #import "data.typ": resume_data
#import "layout.typ": show_resume, setup

#let resume_data=json("data.json")

#setup(
  show_resume(resume_data)
)
