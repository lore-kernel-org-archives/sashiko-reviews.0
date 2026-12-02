Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207255;
	b=5A4Rpdl0N2+oguEVicOg/CoOY7Cc5TWC5INSGYjgovTUYtsHsx2GkEks9pmw+flLKDYe
	 rGg9d3dxr9lCPFdbYZ9GOaCQShD5TwPzZO5qeSqtkZrPzggMLmL/uSsjnx4P0TDP/fX8M
	 PxetPf8QQA//kAm9A13ABgBpZ+9NXda5obF1Yinbe+7jPYtkSKSS4vVGFSPHQ9H/5nZQ3
	 8UMgbkZAZc/61MANrT8+6+RXtwAxg3nY/Ltlw9dnTq2FjQfRnc7nZL6nKrR3vVgYgeWNt
	 hceg5OP7l4iwdn27+4dazyoUmOhIG7v/Gm6tX4DCoAZ+F75HODEZiw9DswySmgBUlJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207255;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7Jp1bxtSnQVLBjtGMe3dg+PakMTXwtCXAgp6zfJ6YJA=;
	b=QwB5Pc3G7+MtyekdyTWBlg2O+jglAzjhrmeoNJPA6O4bgVhWsEIhzCHG530wywQpZ7J2
	 1oNjhWXuW6eizfpRrar9cvv7mHo1R6Lg0E5gD+BUPWZ0f764ZovpO4IzStXTUJk3RpmH3
	 7JE1moGL7XeZHwhYifjlvOizR0oodR7jvhYezwSfvE/aDm6ZmnmKvqBa6/NfruZWsdNZx
	 dto0wDv6PhdMQ/pP2+pZQGVodpvzyzUuDp9uhTChTu456nQxHUGwoUZI7DovMrDafJiee
	 lXfWwDlCyzrOh9Vchm70/R5J9ExGoZ5hKPCyZxIX+Kil8WGZgFRV+pPv5ERWian5zYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LEJYd/J5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FCD606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 10:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEJYd/J5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73971F00896
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 10:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207254;
	bh=7Jp1bxtSnQVLBjtGMe3dg+PakMTXwtCXAgp6zfJ6YJA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LEJYd/J5Dg42lD6uMWzp/ANCM1eIPPtfiGfCTLh2jJtmB6r11tdK/Ol+Euyh2UHOS
	 Rzyt3GqBvH3VqBKasRq8FBM7zXTF7Puvrll9QTj2bcsAzIfnXVnYJxJ2MnzQ8GlKrw
	 tgRne5um7kG7q+X6ouNVcs+CV/8ZyYbjMPuNTU5kHK9B8pW+SahTUBoMItquMfQvEK
	 yoYRUHMP45p0yNoa9pWv5kP+C6V5OZcM2wV+jwLz4Gn0qw5sbUnCtq5ZyUF9WRddib
	 UxJrh611gdtOY7sHn9jGgWnCH6iczs5gx1sP1uLOK5tR7rCk/pzx8aopC3SQ+6zudj
	 CFiJFVg8+oFiA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1084258e87.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 02:27:34 -0800 (PST)
X-Gm-Message-State: APuU4Z+tmgu20NVeI6EPcfkBNHPZr7HVNq2sU41s7mPcxL5fuP5JhOoI
	cbujMM4LtqJ5UxUmwz55Q/hSoBuGAwQihYl4uolTz69bIT+2JtQlF/tXBcfsLiuh016hT9JA4iD
	Ob4b5PlHZNoKd7PXdCHlCQan0ZjfdENg=
X-Received: by 2002:ac2:4e08:0:b0:5c3:3b1a:1bd with SMTP id
 2adb3069b0e04-5c33b1a025bmr5973949e87.36.1796207253441; Wed, 02 Dec 2026
 02:27:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
 <sashiko-outbox-245433@kernel.org>
In-Reply-To: <sashiko-outbox-245433@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 11:27:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLm5DG8MX8Vn2jK_e9134RjUNr1CUL21z1NBFA7XSoYZFA@mail.gmail.com>
X-Gm-Features: Aa3M54qZf5ZbPi3Pa0FV35Xbw_-BfQ-lrUSQWmDngoOF5TEfwxn-oW_7QdWQGEk
Message-ID: <CAD++jLm5DG8MX8Vn2jK_e9134RjUNr1CUL21z1NBFA7XSoYZFA@mail.gmail.com>
Subject: Re: [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD regulators
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mfd: db8500-prcmu: premature EPOD regulator removal breaks
>   consumer probing

No. Consumers have been patches through individual trees to use
the power domains instead. There are no consumers of the EPOD
regulators left in the kernel.

Yours,
Linus Walleij
