#!/usr/bin/env python3
# Author: YOUR NAME
"""Regenerates Portfolio/resume.pdf. Needs: pip install reportlab"""
from reportlab.lib.pagesizes import A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, HRFlowable
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib import colors
ss=getSampleStyleSheet()
N=ParagraphStyle('n',parent=ss['Normal'],fontSize=10,leading=14)
T=ParagraphStyle('t',parent=ss['Title'],fontSize=22,spaceAfter=2)
H=ParagraphStyle('h',parent=ss['Heading2'],fontSize=12,textColor=colors.HexColor('#1f3c88'),spaceBefore=10,spaceAfter=2)
C=ParagraphStyle('c',parent=N,alignment=1)
s=[Paragraph("YOUR NAME",T),
Paragraph("Email: you@example.com | LinkedIn: linkedin.com/in/YOUR_LINKEDIN | GitHub: github.com/YOUR_USERNAME",C),
HRFlowable(width="100%",color=colors.grey),
Paragraph("EDUCATION",H),
Paragraph("<b>B.Tech / B.Sc. Computer Science</b> – YOUR UNIVERSITY, Batch YOUR_BATCH (2026 – present)",N),
Paragraph("TECHNICAL SKILLS",H),
Paragraph("<b>Operating Systems:</b> Linux (Ubuntu)<br/><b>Scripting &amp; Languages:</b> Bash, Python, HTML/CSS<br/><b>Tools:</b> Git, GitHub, GitHub Pages, curl, jq, VS Code<br/><b>Concepts:</b> REST APIs, JSON, Markdown, binary/number systems",N),
Paragraph("PROJECTS",H),
Paragraph("<b>DeveloperPortfolio</b> – github.com/YOUR_USERNAME/DeveloperPortfolio",N),
Paragraph("&bull; Documented system hardware and Linux command outputs in Markdown.<br/>&bull; Wrote Bash scripts for system reports and timestamped tar.gz folder backups with logging.<br/>&bull; Consumed GitHub and JSONPlaceholder REST APIs using curl, jq and Python.<br/>&bull; Published a responsive portfolio website with GitHub Pages.",N),
Paragraph("CERTIFICATIONS (PLANNED)",H),
Paragraph("Linux Foundation Linux Essentials / GitHub Foundations – before end of Semester 2",N)]
SimpleDocTemplate("resume.pdf",pagesize=A4,topMargin=40,bottomMargin=40,leftMargin=50,rightMargin=50,title="Resume").build(s)
