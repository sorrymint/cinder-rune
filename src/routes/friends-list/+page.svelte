<div class="page">
	<div class="card">
		<div class="top">
			<button type="button"><a href="/">←</a></button>
			<div class="add-friend">
				<button type="button">Add A Friend</button>
			</div>
		</div>
	</div>
</div>

<style>
	.page {
		min-height: 100vh;
		display: grid;
		place-items: center;
		background: url(/rune-pic.webp) center/cover;
	}
	.card {
		background: white;
		width: 100%;
		max-width: 800px;
		min-height: 500px;
		padding: 30px;
		font-family:'Gill Sans', 'Gill Sans MT', 'Trebuchet MS';
	}
	.top {
		display: flex;
		justify-content: space-between;
		margin-bottom: 40px;
	}
	.add-friend {
		background: rgb(185, 185, 185);
		padding: 15px;
	}
	.grid {
		display: grid;
		grid-template-columns: repeat(3, 1fr);
		gap: 28px;
	}
	.item {
		display: flex;
		align-items: center;
		gap: 10px;
		font-weight: bold;
	}
</style>