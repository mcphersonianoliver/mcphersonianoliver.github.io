-- Each group uses a paper id or a standalone title. A title can override the paper's.
-- Each event is {date, venue, location}, optionally with url, note or locationFirst.
local seminar = "Applied Mathematics and Statistics Student Seminar"
local hopkins = "Johns Hopkins University"
return {
  upcoming = {
    { paper = "frechet", events = {
      {"Jan 15, 2027", "Joint Mathematics Meetings", "Chicago, IL",
        url = "https://jointmathematicsmeetings.org/jmm"},
      {"Feb 15, 2027", "Applied and Computational Mathematics Seminar", "Georgia Tech",
        url = "https://math.gatech.edu/seminars-and-colloquia-by-series?series_tid=31", locationFirst = true},
    }},
  },
  past = {
    { paper = "frechet", events = {
      {"Nov 2026", "SIAM Conference on Mathematics of Data Science", "Salt Lake City, UT",
        url = "https://www.siam.org/conferences-events/siam-conferences/mds26",
        note = "I co-organized “Geometry, Dynamics, and Inference” with Mauro Maggioni and George Kevrekidis."},
      {"Nov 2026", "INFORMS Annual Meeting", "San Francisco, CA",
        url = "https://www.informs.org/Meetings-Conferences/INFORMS-Conference-Calendar/2026-INFORMS-Annual-Meeting",
        note = "I co-organized “Optimization in Data Science” with Mateo Díaz."},
      {"Oct 2026", seminar, hopkins},
    }},
    { paper = "portfolio", events = {
      {"Nov 2026", "INFORMS Conference on Financial Engineering and Fintech", "Stevens Institute of Technology"},
      {"Apr 2026", seminar, hopkins},
    }},
    { paper = "bundle", title = "Nonsmooth Riemannian Optimization with Inexact Manifold Primitives via Bundle Methods", events = {
      {"Aug 2026", "Modeling and Optimization: Theory and Applications", "Lehigh University",
        url = "https://coral.ise.lehigh.edu/mopta2026/"},
      {"Jun 2026", "SIAM Conference on Optimization", "University of Edinburgh"},
    }},
    { title = "Convergence Rates for Riemannian Proximal Bundle Methods", events = {
      {"Jul 2025", "International Conference on Continuous Optimization", "USC"},
      {"Apr 2025", "Jr. MINDS Seminar", hopkins},
      {"Apr 2025", "SIAM Student Seminar", "University of Wisconsin–Madison"},
      {"Mar 2025", seminar, hopkins},
    }},
    { title = "Empirical Wasserstein Barycenters: Riemannian Optimization Guarantees", events = {
      {"Oct 2024 · Jan 2024", seminar, hopkins},
    }},
  },
  venues = {
    {"Sep 2025", "Summer School on the Mathematical Aspects of Data Science", "EPFL"},
    {"Aug 2025", "Machine Learning Theory Summer School", "Princeton University"},
    {"Apr 2025", "SIAM Conference on Applied Mathematics", hopkins},
    {"Mar 2025", "Statistics and Optimal Transport Workshop", "Columbia University"},
    {"Dec 2024", "Optimization Workshop", "Universidad de los Andes"},
  }
}
