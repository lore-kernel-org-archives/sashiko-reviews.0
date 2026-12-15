Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797371379;
	b=lAwfbZHnO8ol8bJsAXbv8Uz5ciR0abShoHPT5J+rUm43e3jY6JkTxWhTIVeVgb3TKWQr
	 0i7tbmivaHjnrW2UmNDMCAVc9he3wuMen/R6rNRq2rzWeycOYL7u90d0V+ztko1YqRhJ4
	 pp+gQXuOXAjVrrwOidLhRqJMQRLAsbTGXGjSmSQxzFYo10cdig76qZtZd6ugdnSxM8kv3
	 IhyUXQ5HnGuYdKXfR8GqA4mMKRns3+ejgZBMjzdVyyjuBVjmDGMNBfOekFXLc6tAT8X4W
	 yH5LAh6ZgLmoNbEks7ztBnLN1kfAB4RO3Ai+rGsMEIqUSv9rYxDvybdkaZ3WdqA3Wtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
	b=jr3lyoWqpEQiDn071LrcRLt0lhhqvDjAQnGigi7/pX5uP+tsuvArzZHxr9UwqBFl+M5m
	 vh90dW6ouSK/RDDGDgNC2KpZis0DasVpZZeH1yjjYDNYVirFXNOc3p304HPt76o4bVhAK
	 dqglJd5tqN8dQnWNbGNgbp18aCE5F5XQxF2PU2TkD1Dd94Of+fpYM+gtWGmORRANLy29R
	 P+5Vgrub+8chGMvP1eWeOtEytOLRozSzV4PdNJcVdH/vMkk+ps66jTw6bMB2MGHPC+zBu
	 Oh4Uit59db8Kbwft5i0r2IrCusyNvtpPQvC28gl0t8LFpr5M/Y7dpklDeATlxO2xHDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csw+ap8K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FC8606A6B8
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FC8606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csw+ap8K
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560369c1dbbso29951cf.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:49:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797371377; cv=none;
        d=google.com; s=arc-20260327;
        b=BPtSQMq60J+ZZkE3YDcCCBC9+oJEuRbayBF25cUJG5+YsMdd6J6MXK+m24RpNnGfkK
         E+3WDBiz2TjP2KBMvA7aZPxNKBM5nLyJm2ytDq+EdWgkkCMjCAiMmW9u556JNtP1eEyp
         LJfe9CP63IgLQjkuTdP38UbevmjQuRBM7DdX9i1SWJ/CXfogNSK7fjK2GoOtvROKDJk2
         Wod1gKLqud5uKNEM0M3J07NHyLZ92PEkmP3DTxvyYrUqaGeyuRQIbZ0VkdQnrNdC66OU
         08OtsBxhfQVCHvi52Usa7MFT9aKWFr1vlh6XXWApK/XHE4M8D9f769k6swseFeNUm22i
         AWOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=jw34efWQ4+VWBJyhhhUbctpeVgLrQUICQorcdbIcimn5rKURRfIqYJJ+rbZ3KFC9fy
         0hiix7z2BCIeB+g8l0uuAdNpPBSF87aWq3g/njUtad9sWwxPo8WPOPqAR3AG/itDh8sI
         rmEAbFpRyLIK0ZGF8FqHA/VSjxGe/G/rH0MF9th8tAnTT20sNyemU2MHxLIGHVDqZ3x7
         76qIAkaX7sXQHfaZW/Qt0OsydL22Wdn6GGQFjG/Ae2dhNoM8hdiqY+mdWYp0Qs2qYAE2
         sWTw51fYvlcUW0iJyx5rFMrIeefVWyObyaEA2zrBpmLo1DmFFO9c9S/y2kPelVGRXnF+
         dLBA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371377; x=1797976177; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        b=csw+ap8KjaL3bbYqJj/6IehrMpF0M2D7krh5NXigpxcgtlE6HT7uppwMu9dwZMEklK
         9p+F5GruVDv2cIY3OtYSkIuBj/7CwfGHu0wGvSUNs5ijNEnNJPEcR8zeI3uLv+/JWAwn
         74/lS/X9BGLiE0RDi4eQzRnTQR7qGjPOzUIe2/4m4ttCwFpU4yDAGNQ0T9rbWTPxiEVm
         1HY0HuanusN78U4cpDEqQjCH2X1xK2O5M4Hfk+RsRs/otHcVMg1TkEhRh7LgKhQpXGyK
         G6b3Ef+QV2rLel+rYr0Yty5HnO4NBkOoUNlKrqP4gM4CVlZdaCQyeGH61LFFwWRdTQUu
         rqtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371377; x=1797976177;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UO3l/UPbMd3FrPWgUoq4BF/HnAaYc5TCmuZm5GzEaZA=;
        b=o3wgTtTJ/B5o0l+J/FGaxUZ+EH4Nt0ZuffvYi5gMAFmA+Vx9rGgyyPAEgKGJWkmD2E
         +H3sDj4XSamOOIDg88uacpj0kZjXSew6+fGLq64mQzXtwfJE9O9tfAPiD8D2wSXqpg53
         Kv4DSskzN0n2/n4nXS6BnTBj1V+vW8D95hqP85vFB3aManxrhehLrnB1pkU1/fvNkju/
         nCuq6G18yQ/n9wjB1lnr+mMcZEHc4mS96ao+hkKUIv8rOFURbcgZf7PyeXOKKSCNeR7C
         PrrWqkcKL5LO3BXVDvNotHT57ro6iAgMoLVjTdUeVbXw2jkObVmWeC7po54fYCI703jI
         GRtQ==
X-Gm-Message-State: AB4q+uFPMMI8AWN2HsZ4CxHSPs6lYylIcI9F7rl2B/MiZYhgr5n4CYUY
	TIaVw5i61uIQE+Gm9dHlN1mofZ/PgzL4vkeUMphkRYCS70iJ1x+lyAzPgIyad2bw9Jb0HdsJmeo
	0nvn4yPrqpUsOFtq3vImy+qJQvrt8wgm54pO5SiGwhTqfYNc+bWNWiN3J
X-Gm-Gg: AZFdTZdLaPNnSVX33tz0FqCZU/ddSfN2B2VIBTpeNeiHaK9DJXDOLeTo00OjwcHQveV
	eTPXO53mJWLZ7QcZfyKr4cz816QcawEFKQB3657GPuBCo1f4B0iYzfmOXQc1G4SBOf6PB8HFOWN
	Ts7WX1C1qazuIE3fVaPqrviBuBo1MygSisQU2RS+GQRrJKDqosF/jRapsf52Rq6yWy/6UvSS+su
	tl+/GGLF+gQmKuPGps3Thp8H2uO/A/Mj0HtURjPkZaDJltONgRg72egYW9tYuACTV9ocRUzXZqR
	eb2Nb8FERquY5vrbnlLoQxfEgHJ8jHTRwosTAh38Zuz9AZ10ztcaSU1WW/T0dqsW8EzhvaI6gmL
	S7SDm67vN0L0kC+9E9VuEGHXKLtO08TRdtNv42OXa7LbS2Ph1BfUsB7M58+zKsgEiv97pLVqiqg
	l6+EcV2EJat4hJ
X-Received: by 2002:ac8:5ccf:0:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5603d71b154mr4291431cf.7.1797371376026; Tue, 15 Dec 2026
 13:49:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797367001.git.irogers@google.com> <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
 <sashiko-outbox-271488@kernel.org>
In-Reply-To: <sashiko-outbox-271488@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 13:49:24 -0800
X-Gm-Features: Aa3M54rq5vtiebATIvOR6LQY7pxxmdgZhwldGbC15EnHJZXg2CKBi1U0Up5gxT8
Message-ID: <CAP-5=fWRQQd+obXWq8zkMyuPSQAi6q8uXQWLqUzQdubKhjFA7Q@mail.gmail.com>
Subject: Re: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
>   exceeds 8-bit format

This issue is discussed in the cover letter.

Thanks,
Ian
