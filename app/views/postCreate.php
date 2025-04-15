<?php if (!empty($message)) : ?>
  <p class="form-sbm-status <?php echo $succes ? "succes" : null; ?>"><?php echo $message; ?></p>
<?php endif; ?>

<div class="form-wrap">
  <h2 class="title">Create your word</h2>
  <form class="form-handle-word" action="/post/create" method="post" autocomplete="off">

    <label for="word">Add your word (only letters and ' are allowed)*</label>
    <input class="inp-text <?php echo isset($errors['word']) ? "invalid" : null; ?>" name="word" placeholder="Word" value="<?= $formData['word'] ?? "" ?>" contenteditable></input>

    <?php if (isset($errors['word'])) { ?>
      <div class='sbm-err'><?= $errors['word'] ?></div>
    <?php } ?>

    <?php if (isset($errors['existingWord'])) { ?>
      <div class='sbm-err link'>Watch this word<a href="/posts/<?= $errors['existingWord']['id']; ?> " class="word-link">here</a></div>
    <?php } ?>

    <label for="definition">Add word definition (only letters and punctuation marks are allowed)*</label>
    <textarea class="inp-text <?php echo isset($errors['definition']) ? "invalid" : null; ?>" name="definition" placeholder="Definition" contenteditable><?= $formData['definition'] ?? "" ?></textarea>
    <?php
    if (isset($errors['definition'])) { ?>
      <div class='sbm-err'><?= $errors['definition'] ?></div>
    <?php } ?>

    <label for="example">Add word example (only letters and punctuation marks are allowed)*</label>
    <textarea class="inp-text <?php echo isset($errors['example']) ? "invalid" : null; ?>" name="example" placeholder="Example" contenteditable><?= $formData['example'] ?? "" ?></textarea>
    <?php
    if (isset($errors['example'])) { ?>
      <div class='sbm-err'><?= $errors['example'] ?></div> <?php } ?>

    <label>Add word tags(only letters and ' are allowed)*</label>
    <div class="tags-input" data-current="<?= $formData['tags'] ?? "" ?>">
    </div>
    <?php
    if (isset($errors['tags'])) { ?>
      <div class='sbm-err'><?= $errors['tags'] ?></div>
    <?php } ?>

    <button class="sbm-btn" type="submit" name="submit">Create</button>
  </form>
</div>