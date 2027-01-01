Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780611;
	b=gUzwU8yEdRuAFuyrt9O5B2ot+cGC+sSLrxvY3qgmKE1f6kB8wcrP26PxTUGjTgAM5mNT
	 daGA8S1zuYwqTlvKjIWE2odDTz2ysMggh0hmPdU5eYt6nFzWxchWT+0YO6aNXxN3HcEE9
	 bNzTweXylw0JjCJiM6HFmwWr1tK8Zso7bcnmoQQdYBJ+MDaQ+BuhSa8NJO/VT+aXaOWKR
	 LH6+Q6viMwwaZPJMmsn1nFuZlkuLtjL+cOFvHY3RelZJ/dI5vLDoj6nek48qdHAl/HrUG
	 71F7ja7arNVHiwHJds8cOEKeS+S2t1Qjgc0lK5CXGNgOPU5aUmuXfeNdGDQCQZthAMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=bpdAqLAmv9tkIa5z3OyhWtom3Gwq2WVM9lHC3j5tvX1Korizao/k2MJYxKYM8w3glp77
	 pj87hJLGTbsCzTDV5spvH2W7u7ecQ3HVQ9/rseq9MxXHwvha06KYKJb2zy+0/7S8ELFEC
	 21EQb/dC7SMjghoflG83ZW2CE99ETubx9F07c0E9XbDPAiDehrVgm6mj+S0g5oCBT0/KL
	 5vVbz+6CmJ/MEaa1SuqPyAzU+IAE6qUE7kif12awQJ0O8hJPhPFo+D6+Zhd9YiG1ymbkN
	 qbnLz5JO9l31+FEpP68ypDf6wV6jpM4mGK2DQonVZNgEWQ0IiiDwQJDoQdf2aBSGuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=KV5VK6Yl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tn6UyKDn;
	arc=none smtp.remote-ip=54.240.27.35
Received: from a27-35.smtp-out.us-west-2.amazonses.com (a27-35.smtp-out.us-west-2.amazonses.com [54.240.27.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05892606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 05:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05892606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=KV5VK6Yl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tn6UyKDn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798780610;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=KV5VK6YlxoOhk1JQBVgggT54PtT18T99IPa3IRXEQkQz62EFFXgTsqKfZ8CePzCr
	tei+a2cwT3dpFTIdP/TG1a1S8BHvV3JX7D+3ZEz/ZbWjKmr807CuiFh46z4XOMbpN+1
	uCX+0wvLQWpa1rj990oGkR4XHKXEV3MczCIDxSHs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798780610;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=tn6UyKDn4Y8Z/EbIjOPbT60hRXAPJHKNv1x3IBx8R9xPrgh85JuYsmcOGPFx4dkK
	LwpXTeWTl4qWXAYA544iw2TY6reRM/PjBfpP4hdDafaQxqUBKI0y9f6v+bZ/sobyHC5
	yAiLmpBO3OFdP6Ebin6rdAFjkZsA3ZbM2cZznqzk=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lewis Lakerink <lewis@retsim.com>, Oder Chiou <oder_chiou@realtek.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: codecs: rt5682s: Don't reset the codec when the card goes away
Date: Fri, 1 Jan 2027 05:16:50 +0000
Message-ID: <010101a2cfade846-28b641d7-b6eb-440f-9817-762845f9b8e0-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294499@kernel.org>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com> <20270101-upstream-rt5682s-card-rebind-v1-2-795f0f015a4a@retsim.com> <sashiko-outbox-294499@kernel.org>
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
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.35

On Fri, 01 Jan 2027 04:33:02 +0000, sashiko-bot@kernel.org wrote:
> Can these regmap_update_bits() calls undo the hardware reset performed in
> rt5682s_i2c_remove()?

Yes. I checked this on an MT8196 Chromebook by unbinding the codec
driver while the card was still bound, and then reading the registers
over i2c. With this patch, one register wasn't at its reset value with
nothing plugged in, and five weren't with a headset plugged in. With the
v7.4 driver they were all reset.

In v2 I'll make the regmap cache-only after the reset in
rt5682s_i2c_remove(). I tried that, and they're all reset again.

> Can an in-flight rt5682s_irq() thread still re-queue jack_detect_work
> after this cancel_delayed_work_sync() returns?

Yes, but I only got it to happen by waking the IRQ thread during
rt5682s_remove() and holding it up on purpose. The same thing happens
with the v7.4 driver. I'll add synchronize_irq() before the last cancel
in v2.

> This problem wasn't introduced by this patch, but rt5682s_suspend() just
> below cancels these two works in the opposite order [1], allowing
> jack_detect_work to be revived during suspend.

That looks right, but it was there before this series, so I'll leave it
out.

I'll wait for other feedback before I send v2.

Thanks,
Lewis
