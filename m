Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501912;
	b=VrPQ0Ad0/7YSYbULQ5py7+IrdkyB9kXvULxuuKiE7nWxj7dxgLEsb+uUAhZAZ5SwP03D
	 +8NI77LgBazvYtaFDIAzSg0oCpYcHKMDlydx3iHbq+c/wnTq3+u8pytpgyXkXRYev+M04
	 nOs4tBrpKyaSMtp9DfxCkBGwtgoKBcqGDPXLmC0ERdZbb46HuLatk0Y4i3/jOyGFrnldK
	 ESBsTUGtXUYtLRV+fSpjVUzKQ6PUAS/+JixuOfjy+P1eUQqgcPchoH4RUBvNzXaaB/Apz
	 ppjxyQXISJA/ieOeE1FAQQen0M+o6ieeWV1Kgzh4+WJ2BGSPOtE9YnZftjcluxGkkHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
	b=FoLMq77FceuW7SoC6E+rar98hLU+tzBsftLaSpf2N10I44+yWfzqYy8b4hdy/ipqwkZb
	 891DMPvVy5tH9biLFI6Q+uUUMJMvnSXEjgn3dEb9ZIbbpReGQU1JYxe6ii0aSe+GH2UPC
	 9JwJK5lSmFqSWjJMrVXRHn67gCtM0AVOUP9Gb7FhjDlaZedNjI7pCe8m60pu6JYNcrw4K
	 9NxtA3fOnklSt4433hqjosAoLNPQwu9eIPd7GHkeAmrOUlhNa05p1Ipby3KQwq4JSLjSm
	 rJc9rL8AMK4Pm1pa/A5LfjzNRwgpqB4MIXdHmJ0LwTIqsDhEIjvEtr6pnypEkZP8a/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efchC9EI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4C7606A330
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 23:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4C7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efchC9EI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so4865931f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 15:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798501910; x=1799106710; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
        b=efchC9EI6e3pWzKvIY/WYqrtCDPfQL6BL1aG6B0fzb2W4JvTNuhbwtps3nFIcLZ6U6
         +ngDR152hglJHEghlz1KlEzhhGlz7fe1SmH1/9aY9rzO/thJdCu5e2QZM65i0KXHoktt
         ZLGrJgX4yHH5y4ozUy3jOuK3WdGnDF/Te5bUlJbxzHumYidrFQndfeWdZYijSTsFjZK2
         hP32eTHVv5DXU6VQTL5RSNp96oHc3m5pFF6AChySt4l7PvZkF8HuXlY4eInqtFLGcF3d
         QYqx5zBZXn+70Wl05ycwj9/DMsFu55PzshKxo7D1LLiteJYhoOZ6h8nfqfcDPJrHfNiB
         isTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501910; x=1799106710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTAYmUmiMEREtOUjhqfnO3WrY5qCOxuiExSyGjvNzvM=;
        b=OCFy/gHuRYqgZaHdYrs/nym1T+I65daQXwE8gBTs96/CUBUME+cgxBrzv0Nqt0gSh5
         bXlUDdQo+I4QjhMCKxRO1PPiyp2hnf+UPbF1ywVG1gNbV96qB61HHo1S/+NKZs3q1+MN
         mQtgFFLnU1uot8ZsL+r8vB3H0N75D6LEeSNuO9uajPckVLmekITbhFAfkxOZkCGdXVq4
         NChEjm4Kx66Ezx1CcFYl0FGwnTXwJrhw/WQg4iG1riMS4AEXUd3q54a4KJMrt8vMzBLP
         Z2yBAzYQcndwoh92VJeRGJYDCmI+yzQQhd1ZjM7ef1g+Hv6byMCWKUO6QERK30nyMJnU
         4HQg==
X-Gm-Message-State: AB4q+uGwLjkXGazmdpJJXzbQJPAtUjGiC/aDTLgBaKXZqyducNlsb0j0
	MZXbgWYbpf+aLDylVyROeRtMZXIDzcwqk/EE+otUPk9Ogi4tsC/D/RT0bVABkxHHg3Q=
X-Gm-Gg: AZFdTZeW0xAVCknzwwnvNy+pQka5KogU6I0XiteEJs0Pi4cPbz3BM8mEtdhlD6XXrU2
	2CFiDYjkxyDgBXmpWbhUDLRxxhd6ZYNniapkHxhjfAzpBL3iKaoVsX9/vHz5dh9GgZY2dNRaVkP
	5Iay95KKrFjhXnfEGdkEd8ozSi8inZCA3CRCQ3aDEt1PeoAN18vdYAZ92lOnzkr/79Qh44KI2lM
	7tsaBTpCuwzOnG/DIj3JlH3m6YR/9lmiZlSIO8f0t9ck9VUNmYYufwy74v734bBcgEwBOFc9I0B
	skGwxVs7A7pZFPXPFPmWS4SI0MpWVsqT1Tqcd5LDY7ae/e+/lyqaMBtWmc4t+y2i4wfWZ9+CEOL
	ENwZk0EjRmgN4jZI/pYspkVFQlE/3DPdFqri6k10H1c8UcM1ZtSQHKSLS5Mpi0LfjIWpRueiIya
	SDMKeaQ/RS5f4w1PdXsVitdtuvmsRjAJksch4JdI8nPGGO2/g/g8KR+wX7dTc8Jh3o3OnEgvP5B
	ZtDxRIp/U40TEIivHXRFeXVyD2N/2z+vKZ3qUU+Q0lfHSK5vArmQtWbGfGnYUXiApGFkSHggsKU
	7Fb6gRwCdWCDRHxVOoVE7Pv4TbCZ7BHH2MTRYHhUZzQETOE6CekBvQrylykI6pniYJVD5mv05nr
	ym/ChpW93rI9tcJ93tEfikFz+Q5Rerky6kPaqFAch6QAlORtQpDsS7MeTfFPl/A==
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr21027699f8f.41.1798501910277;
        Mon, 28 Dec 2026 15:51:50 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm54977113f8f.24.2026.12.28.15.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:51:49 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: amd: Don't lose INTERRUPT_ENABLE over suspend
Date: Tue, 29 Dec 2026 00:51:46 +0100
Message-ID: <20261228235146.7890-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-290997@kernel.org>
References: <sashiko-outbox-290997@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 11:47:23PM +0000, sashiko-bot@kernel.org wrote:
> In the next iteration, amd_gpio_set_debounce() does a live readl()/writel()
> read-modify-write on the second pin without waiting for MaskStsLength to
> settle, so it reads INTERRUPT_ENABLE as 0 and writes 0 back.  That leaves
> the pin's interrupt disabled over suspend and breaks wakeup delivery.

The code before this patch does the same back-to-back read-modify-write and
also drops the lock between pins, so this is not new. This patch only fixes
the wrong value in saved_regs[].

I don't see the broken wakeup on my machine. Traces of the unpatched
v7.3.10 code, with GPIO #4 as a wake source:

  after clearing debounce of #4:  #4 reads 0x57400
  on entry to S3:                 #4 reads 0x57c00

INTERRUPT_ENABLE is set again before S3, and #4 does wake the system. I
don't know what sets it, so other machines may behave differently. I have
only tested v2 with ignore_wake set for #2 and #4, so not with #4 as a wake
source.

I can add a wait for the bit to read back as 1, like in
amd_gpio_irq_set_type(), if the maintainers want it in this patch.

I used an AI assistant (Claude) to check this and to help write the reply.

Lenart
