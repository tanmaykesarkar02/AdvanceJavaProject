// ============================================================
// Digital Voting System - Client-side interactivity
// ============================================================

document.addEventListener('DOMContentLoaded', function () {

    // ---- Candidate selection on vote.jsp ----
    const candidateCards = document.querySelectorAll('.candidate-card');
    const hiddenInput = document.getElementById('candidateId');
    const submitBtn = document.getElementById('submitVoteBtn');

    if (candidateCards.length > 0) {
        candidateCards.forEach(card => {
            card.addEventListener('click', function () {
                candidateCards.forEach(c => c.classList.remove('selected'));
                this.classList.add('selected');
                if (hiddenInput) hiddenInput.value = this.getAttribute('data-id');
                if (submitBtn) submitBtn.disabled = false;
            });
        });
    }

    const voteForm = document.getElementById('voteForm');
    if (voteForm) {
        voteForm.addEventListener('submit', function (e) {
            if (!hiddenInput || !hiddenInput.value) {
                e.preventDefault();
                alert('Please select a candidate before submitting your vote.');
                return;
            }
            const confirmed = confirm('Are you sure you want to cast this vote? This cannot be undone.');
            if (!confirmed) e.preventDefault();
        });
    }

    // ---- Animate result bars on results.jsp ----
    const bars = document.querySelectorAll('.bar-fill');
    bars.forEach(bar => {
        const target = bar.getAttribute('data-percent') || '0';
        setTimeout(() => { bar.style.width = target + '%'; }, 150);
    });

    // ---- Simple client-side password confirmation (register.jsp) ----
    const regForm = document.getElementById('registerForm');
    if (regForm) {
        regForm.addEventListener('submit', function (e) {
            const pwd = document.getElementById('password');
            const confirmPwd = document.getElementById('confirmPassword');
            if (pwd && confirmPwd && pwd.value !== confirmPwd.value) {
                e.preventDefault();
                alert('Passwords do not match.');
            }
            const age = document.getElementById('age');
            if (age && parseInt(age.value, 10) < 18) {
                e.preventDefault();
                alert('You must be at least 18 years old to register.');
            }
        });
    }

    // ---- Auto-dismiss alerts after 5s ----
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(a => {
        setTimeout(() => {
            a.style.transition = 'opacity 0.5s ease';
            a.style.opacity = '0';
            setTimeout(() => a.remove(), 500);
        }, 5000);
    });

    // ---- Live results auto-refresh (results.jsp only, every 15s) ----
    if (document.body.getAttribute('data-page') === 'results') {
        setTimeout(() => { window.location.reload(); }, 15000);
    }
});
