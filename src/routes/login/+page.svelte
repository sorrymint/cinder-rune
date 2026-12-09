<div class="page-container">
	<form class="auth-form">
		<input 
			type="text" 
			placeholder="Username..." 
			aria-label="Username" 
		/>
		
		<input 
			type="password" 
			placeholder="Password..." 
			aria-label="Password" 
		/>

		<button type="button" class="primary-btn">
			Login
		</button>

		<p class="footer-text">
			Don't have an account? <a href="/signup">Sign Up</a>
		</p>
	</form>
</div>

<style>
	.page-container {
		background-image: url(/rune-pic.webp);
		background-size: cover;
		background-position: center;
		
		min-height: 100vh;
		width: 100%;
		display: flex;
		justify-content: center;
		align-items: center;
		font-family: system-ui, -apple-system, sans-serif;
	}

	.auth-form {
		display: flex;
		flex-direction: column;
		align-items: center;
		gap: 24px;
		width: 100%;
		max-width: 340px;
		padding: 20px;
	}

	input {
		width: 100%;
		padding: 14px 16px;
		font-size: 16px;
		color: #222;
		/* Semi-transparent light gray to match your mockup */
		background-color: rgba(225, 225, 225, 0.88);
		border: none;
		border-radius: 4px;
		box-sizing: border-box;
	}

	input::placeholder {
		color: #444;
	}

	input:focus {
		outline: 2px solid #2b7de9;
		background-color: rgba(240, 240, 240, 0.95);
	}

	.primary-btn {
		margin-top: 8px;
		padding: 12px 36px;
		font-size: 20px;
		font-weight: 500;
		color: white;
		background-color: #2b7de9;
		border: none;
		border-radius: 4px;
		cursor: pointer;
	}

	.primary-btn:hover {
		background-color: #1f6cd1;
	}

	.footer-text {
		margin: 0;
		font-size: 15px;
		color: white;
		/* Subtle shadow helps white text stay readable over stone textures */
		text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.9);
	}

	.footer-text a {
		color: #d93829;
		text-decoration: none;
		font-weight: 600;
	}

	.footer-text a:hover {
		text-decoration: underline;
	}
</style>