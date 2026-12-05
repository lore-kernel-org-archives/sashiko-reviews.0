Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458861;
	b=LT9aXXRVisE+ZUu13jMhpPdoBCEBD19rd7G3kcQ0xZ5hqkFm3UK+dOJLQG4M6PsXziuS
	 sxyXb86wzqvPMdkT3JlbO0sdgQJhWocwG5mPcTeXdk/1DLbr9e5eT6ooljqlVgP+/tWyb
	 /E6NWo9WNmo6lVfysEjT6UX3+iKM0s5IRHmqLzKb/fdC5PhCGMdN2nvlCOkEKHfCUDJa6
	 coazedrAElWZs3fx7AYcQg5/Jb838mwcpuqMqcWhcM6VAb/G2LqY/J/bQz/c/Lq8x1O8r
	 Uo4YQhnA8l41FzaSYKneEwu1DrZh2plQAMVV6A9SNXCFfl/89fd0IRQ7qoAnlY+Vf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
	b=ZjJrw4cNBFoo4ZpVTTI48vw2ZwjL4VdEJpHXwlCptXEtsRJuw78oQbwFuctYK+lI7fQT
	 eeMCQoATNK6f3c1YrcEeSiWpYQb/ksZqNqrOYgkoPMT2o/Gkeh00GjulNGAsmgPtY5qJc
	 mHgKy9qnyRG7DtSqFK7ii3Q2kBKpt6eQjn/kiHUqwum3/krvJxYzxdSV3tsyYG8dVM0K3
	 VUijfCE4pE/1AuNlwUExn3+cYVer57aVCfjIumA9nqsAgSUvnoRthX8bejvyHK2xMCuar
	 Z3qGHclvIWr8As+DzDjqNPpd+j+KR5+KOAnQUKc2Q4JKUSAPOtG0cbu2bnzQlyYPndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaskOhuE;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF7A606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF7A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaskOhuE
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so135960c88.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458860; x=1797063660; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=yaskOhuEBEfyWSt17J4OZYdK3XYykBD/hPdFbcjt2rSTMIlFapmqwsiskCH9lWUdlJ
         CA9ikO+G+5QOGrX3/b6YEUzKAZbBfYrhLUmaetPC+GsfdcuStShAYxz2LdEsy4JrjEeD
         cmvL2aUQYFNG4QfJEZVGHk4sZzi4gm3VljszBtLjIqR8p0GxNAgtzxiKKho1xn5UYXSk
         5Wuy+Y9R5/eN/t8zoSbJmWOkyxeRjWMVTKUxQ9no9hsv8L+nhcybOGmXqa1N7WPWY7ns
         nLOllby4Rmxhfhp3PpvOipmP6Lnt/9cMNQUpfIHdd+EcaVyezkn5KkTJqQCrjHJlPguX
         sIzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458860; x=1797063660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzG68Sb58SDh0GwpxiywuEtuGlg3lnnifkpY8obNSQI=;
        b=jcePaxoLJ9X6jtjVWoXmR6YXSQ0L5P2A6QJh0toSe0XQ9USA67IY4Du9EDJ6/5aN4n
         7cFkRIU4yURH3R4SZA0dyafPFyYuNY2UjYQu39O5iiXX1vzZY3Xcwk+kFc+TmqZLhCUN
         2Y0GnJzGeCpgnl4kc7Q7DhCT1mc8aXHgUMjSweKTgQkthLRl650YHiCmAih+iMEvR6sG
         5d3y9bmpiuXHrSWvEdVUBPZjYuupnlTrfMhJ5id7QPi+HuO5w/QpBdJrAiXFbp6sL8hQ
         GX2zfjMZb4HPHac6DnVbqg4KMIzNcpmG/10VrhQJgZBe4yYHbF5hBdYfIePq9ixiHTqb
         WeIg==
X-Gm-Message-State: APuU4Z+Vy2pyXE/GtTLnW1OwMFWxVap6i3u6Vlm01NDhVwNrB3sp/gnx
	LoLFoltdpqly4iPNSkLnH8HBPyTArNK+r0RBJ3ioh6IEdCwtxXryQgyQHIfZaCa1
X-Gm-Gg: AZFdTZeKtPWOT/TfglWg7tx/OqBlW+bXZZSbK3ZKhiTd4g/wHmLjjIRw/Ict+JrpFkF
	fkseAaDwsxn+E6G6DDuNmh8SDiItfdH6AZr0TB7jbeHNwulha8FFYQloYbHqqhTvRRzIoGBT0LD
	dE4HRn7N9TbGW9C4+deqLEbQe0863ENr18FH726xzb1Pdi19APncNVRETyYGnsiQLRdudS95hTm
	Oir1Ad0rVVwQPL2+oYY3aFk5FkCsuXtvD9d6SWck+ONXVWtgfppH0+/Ce/JrnNK1UiXQctIjUnS
	lAJXc6koMPW2H8vBasdtvSfVsJHwzbbigS7ArvloQcAmUtvZTJWyudpYaHHC+Hv4T4tEzi/hOlc
	sPpJd1RSNDnqWKFb46jLf697PqxdZprgY1eq8YuCm1fOMtTDxKIUqxhhVw3+SPTTKesSUlq4AVU
	8D7ENJsBB1zT/jBWfjtPS4vNM+0DL2YtKQAhhFTPPff/lvHwcFScPQSM2x7LKHKJ+okzgQHErNy
	pRoOryfUlJWI+azu5hUKYefjM3IvOEDEruI5ShGBfR2d54VpoJV3dYEPW/3LtuDx2u4iZXKvLMF
	9xtpHiso6AFUNoN03WVOpOdNEujNFy85bEkVySR4nw49KNRBt1OdAe9ZorBaLQOQqGo=
X-Received: by 2002:a05:7022:2398:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b5d72397afmr6421737c88.40.1796458859921;
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm14487603c88.9.2026.12.05.00.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:59 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Richard Genoud <richard.genoud@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 3/4] tty: atmel_serial: take the port lock in console write
Date: Sat,  5 Dec 2026 00:20:57 -0800
Message-Id: <20261205082057.2597000-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251173@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-4-praneethb2002@gmail.com> <sashiko-outbox-251173@kernel.org>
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

On Sat, 05 Dec 2026 06:59:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Does taking port->lock here self-deadlock whenever atmel_serial logs while
> holding port->lock?
[...]
> [Severity: High]
> Can this self-deadlock against atmel_tasklet_rx_func() and
> atmel_tasklet_tx_func() when a hardirq calls printk()?
[...]
> [Severity: High]
> Does this introduce an ABBA deadlock between port->lock and
> console_owner on SMP?

These are right, so please drop this patch.

uart_set_iso7816_config() holds the port lock across
atmel_config_iso7816(), which can call dev_err(). The RX and TX tasklets
take the port lock with plain uart_port_lock(), so a hard interrupt that
prints can spin on it. The SysRq path prints under the port lock too.
With this patch the console write takes the same lock in all three
cases.

The race the patch was meant to close is still there. Fixing it needs
more than taking the lock in the console write: no printing under the
port lock, irq-safe locking in the tasklets, and SysRq handled after the
unlock. Moving the driver to the nbcon console callbacks, as amba-pl011
does, may be the cleaner way. v2 of this series will not include the
patch.
