import React, { useState, useEffect } from 'react';
import './index.css';

function App() {
  const [resume, setResume] = useState(null);

  useEffect(() => {
    fetch('/api/resume')
      .then(response => response.json())
      .then(data => setResume(data))
      .catch(error => console.error('Error fetching resume:', error));
  }, []);

  if (!resume) {
    return <div>Loading...</div>;
  }

  return (
    <div className="App">
      <header>
        <h1>{resume.name}</h1>
        <p>{resume.title}</p>
      </header>
      <section>
        <h2>About</h2>
        <p>{resume.about}</p>
      </section>
      <section>
        <h2>Experience</h2>
        <ul>
          {resume.experience.map((exp, index) => (
            <li key={index}>
              <h3>{exp.position} at {exp.company}</h3>
              <p>{exp.duration}</p>
              <p>{exp.description}</p>
            </li>
          ))}
        </ul>
      </section>
      <section>
        <h2>Skills</h2>
        <ul>
          {resume.skills.map((skill, index) => (
            <li key={index}>{skill}</li>
          ))}
        </ul>
      </section>
    </div>
  );
}

export default App;