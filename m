Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907526;
	b=Md38DZbzvEDqqvigRDVBXC9/RHQaGzVGcRtUnTGT3Acc11B+9fFp5W3FyxtJ0HUFejc9
	 2fptG5oZK9KeoHHymiOvO6K+etbz2ahw8QG7gjYAt4QLq9jHIg50LHr5Dh5xMIbuZ1lQf
	 sfisP/lEYvuxbLmtYCoFoCCUDtSukF6UQMuseROiJBpZWsPwov+7Ybv7VimIYIlTsfB0M
	 HUNtdwM1jI2ScaNNyzpJFkg/SWGoV3O/yYfyW7BahdGMQ9bkPP7jegpgQXFhSm2uI0FAA
	 +9dOXI90MfBl4V7jT9iaIhtbu/O1WvA5upatv1hk/vdelgDhavAm5aT7PcHskq1pLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907526;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jhHzPqiNupG1UaAZBAj5df0CNP0M2cXnyRYvQsOfvMs=;
	b=dNqc0tpjIrCD4Yg8OPFQkogkEiQjvme0iaVg9MBLL8RkJ6XWcrjxuvAoLab41LFh//FC
	 LLmU7ngmplC5i/kYAJZH42kE053Mgc2pYmFYnckrGlI+nYkLr37+4awmdy1Yoobiy1aI5
	 OXT5dSMxmTIBJi125huEjN9IjFpzGwpZw0oBNh+I4fncx+ywy4/Yc5YXKBcyeu14SbBYR
	 IjY/OAA8MUZWGZWhBVsbYs7LFM8wC6XOW4ID1+xj971QuiWTQVeDRAPOgZSBNaEaflwOH
	 lmXpcODWLC6co6aRjZm/4tAFuZMJJHjZ0zCvaXlnAsUYOiFwkNs7yNxGimQT6ec+5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jstrxed+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253C1606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jstrxed+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF421F00A15
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 12:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907525;
	bh=jhHzPqiNupG1UaAZBAj5df0CNP0M2cXnyRYvQsOfvMs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jstrxed+tPi/pWOhojTPgB9CtXe159z0ZpuMjoJgBXNofa5OEi1t8R2cG14KE+afF
	 AZzdJfGu2j4SSyV0kW+U+4i1BZQayPYEqicTN3j9UxLhig1/uCkKfeKg0zM0kJGQY8
	 GBs1dvyiDqYJO4hVO7ZTBqI9vEfMhkMm55oZnSCaCjCUgsKIbh4+uRh2MD15yDz8MO
	 +ZbFPhM2mxS5Cfkr2d+VONu17KwDx6YJHVZcdIeRfkKWfvj0tPIeYTY8DzzNkn6MWM
	 8P4Ys1AdXBJ3zm4Tl6AjY1zL6IY4x5Q35ojBEmxSR8Y7j83QnBj1kjclkL7KORY2bI
	 azUkAwzOTIRkA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1366714e87.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 04:58:45 -0800 (PST)
X-Gm-Message-State: AB4q+uEoz0HM8JQ4hjbKKz4rD3pJ+xZivTijUVZme2aaT4jx1bsY9kB1
	be4dhhs8U9beqJ4O6uibjdDG7u3gV4bzKLsMtB1JDwVp/ThZg7cdjrZykHR7nL1oXsQ2gtqWezY
	8lQsPNWRhsKyeLmjDEtFZTa3WADB/00k=
X-Received: by 2002:a05:6512:3d26:b0:5c1:606b:ae8f with SMTP id
 2adb3069b0e04-5c3b4a715e8mr1579999e87.7.1796907524492; Thu, 10 Dec 2026
 04:58:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com> <sashiko-outbox-260622@kernel.org>
In-Reply-To: <sashiko-outbox-260622@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:58:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
X-Gm-Features: Aa3M54qR3sO59Okoy08VUG2Mp2VqRhGsXnJxxlQdgqoq_khvPzXIWkcUBylWD8M
Message-ID: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
To: sashiko-reviews@lists.linux.dev
Cc: Xiaolei Wang <wangxiaolei01@kaihong.com>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:09=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> - [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPIO
>   paths

Address this comment in a reply or send a new version fixing it
so I know what to do with the patches.

Yours,
Linus Walleij
