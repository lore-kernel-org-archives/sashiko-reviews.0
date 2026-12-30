Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659202;
	b=MLigw07i1MysvQjeKU8oGk1hW4M+KfEXw4lJ+xJz6osyvc3u/FPpBuqKVs1KqGzzKwO4
	 xpTzHad1be9BilBLaLScS2Jy5Zv9EbZk9W3AmtkZZFVQnqrHrHLJyfMRCgMF6UkagSCm/
	 Wn+nQWzvmf3tV5QhTNBg6dRPduTeHX8zaC5FCqAWDyW2Y6vfUm36dm+0ktnjErbFXjFnd
	 xsh+OQkutP/Ye+L3iseYOECSAWgiTLrcuIzkK4ka5az6ktwjH08Rk/Xfpe3N+0Kigqrj7
	 Xlkmsp7iBirLlGCLmjGyufvjjJX0j41RgSmmGzBf7rVPGfMSnPvy24RThIAHAvMSXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
	b=JLgR9/1l+CcyfoqqbGjYaZAHX8AePZom5VCkOgnloWQmYpa3qseP9RpsTG23mi6IuNJX
	 ybz94EhsKLwpqmSArW7C0LOZG3n+fyGqdzjla0NauKOA7G3SenRRISHCDm1sq5IF5cLoI
	 gJVSg+v9dO79ETU7rLgPxj9199gxUxh0LHa4A6eeQ5hshY85qAZlRzZciD8GgCD7r6D57
	 o+LiC5e3wrj623tOrdE+DaawpwuLJ9LjV1iI8G9OlkDK3IUEi5tvtHPaOhuzxeKm0fLfx
	 uvEjGONMbsXnn5AqTVZTQAg/ShoZ9S7CLrzFl/AUH8A18d/pfhoekukwrYoEIDw+D4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QozEZLkW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F70606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QozEZLkW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso49062765e9.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659200; x=1799264000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=QozEZLkWcbuDzq7Ezf3wfiOmtpfC0v4C7T9Yk1PiT8aU2vlR2+L/jQTrc/Slj5CtaU
         aihUuxbd05Q9AYpQWRRUQ1Wak2lfAUl0kPbItYWAvxLf1gZTwdS7y6285MAKxinOyS0x
         1TfctI/VCqjAUCrbXDdbLy1BGWPefg55vDbDm5lsK+wxTZLXA/pIHUKMqrIFsdqDpYPy
         58NZJsWDUHv1KSgrh+gyHKvDzjtesN6sMUNMLacU49z/bellQYBdYnTfthgc+kBXgnh4
         zK3KEzYj9DrVg+F+R6bqw8xHz4vzjeDcNT+fCIo+OEeUGr90447AQTBcPnUSVhtkkFRJ
         hiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659200; x=1799264000;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxJfAIv255RRj70CtUJlLDTXSKr5FHKp59Uvlox8kJ4=;
        b=rAGSfwKocubt5qXmfU5JLJ+EfT9cMASK4biQaAPrBSBCbevgXEvRdKxjVRDYBwUJv0
         cCmnuiJqY6SAgweAYEIch9OJt74+X6Mr9+ATMTu1BuDUT9U5UyKTDML1h70hSEsWgct2
         fvSftPtB41A1m6g03oeTb01OzM0gZl4sHRhJsYM76VmB/gm2Z+rurNuvEeVydI0rXlLP
         uEcWjszKSCNv1Q9jpgXx7w3ndkTjaowFzzZ6hMcXu9aOguNtecOlpKeRs7X6ztVjJAUh
         Upya1nRyZwyBH+FrHTNIVHHqKhEMVfn1aIJBHqQ4isQZIaRH777G4HaM7uLpXYyhW/4C
         vOpA==
X-Gm-Message-State: AB4q+uHLL1ozMopfsmoe49XRzmGbqdWbVuhqzajVc51AtltwX+F+uJuH
	LhY7SvSJcc6JXvyQXouFa4UUBZFB1acClerMGLl/fLOO4ExD1i9yf1Od4dh7C3V9v1DS9ktGxin
	TrieHxGI=
X-Gm-Gg: AZFdTZdeSBD6CUcs6e91pUTrdpvGMpACV/zunyzBSyfOaPmzQiWSu7iOoOE5JhbPH1d
	Bm2OrE8ENK09N9hPtupD6xez7oQQkkuxkjImtc+e2yKlbNTICaZsimUxR7+X9fRfEUiW6jaJ716
	qB5haGEE3L/TulYOpQ9Lgrhd3al6TrvBeWHaRvioLu9+PSw4KBM6cuSOTv3wzfhJnLEWNVCNehr
	zKyiZcTZTKREV/CuACUHKgMNtspsHDuhHz+lxaaKdcOrOG2izM7qKjsF3tPKqw5ILCxpsMslFJz
	C9J8J4vVcO17Ve8ekNnO2tNcyn+fJ0MyXlK8v4clqlTTjd9FOgkoWkb0fb4HSgbjh8iw7SsIgh8
	3Tnzzl66TD72OPll6CGOyNBiCv7jx00VdGLZf22kISp94yP3AM849Mwsh1IbBkMkkf7RxHu3wAP
	3zOSMmOyNYNXvDgdNWwXgKulS5iu/L18WuZrTI+slIYNZw2FcNYkHFFNdWPCbzGrVUDiQKCW/AZ
	lTWLY4K0nm0u5ZBWGUUtN521zROoTH8qKpi8iqMgD+HWvhFhs7wK8GP45CyouVUUnZOmJN1V+gz
	eOaa9tZzc4C0LLyyZdUJs+RbvfWBMD9T1rIrNB4LNIatoA41kNsUxGY0GYCPttNG9Es05CXq7YQ
	U1iPV1DIaxIZ6ZOk=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr359515465e9.14.1798659200360;
        Wed, 30 Dec 2026 11:33:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm669047495e9.2.2026.12.30.11.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:33:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <sashiko-outbox-278502@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278502@kernel.org>
Date: Wed, 30 Dec 2026 20:33:19 +0100
Message-ID: <1j4ibusgw0.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri 18 Dec 2026 at 19:21, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: clk_reparent() corrupts active
>   hlist_for_each_entry_safe() cursor
> - [Medium] clk: clk_reparent() rollback corrupts clk_change_rate() hlist
>   traversal
> --
>
> commit 485f6fd641bd582c8ddaf434143068aeeb311365
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> clk: use __clk_set_parent() to switch parents in clk_change_rate()
>
> This commit replaces the open-coded parent switch in clk_change_rate() wi=
th
> a call to __clk_set_parent(), extending __clk_set_parent() to call
> set_rate_and_parent() during rate changes so that a refused switch rolls
> back to the old parent.
>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index c8ab47762194a..16ca51eae7507 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>
> [ ... ]
>
>> @@ -2499,20 +2509,10 @@ static void clk_change_rate(struct clk_core *cor=
e)
>>  	}
>>=20=20
>>  	if (core->new_parent && core->new_parent !=3D core->parent) {
>> -		old_parent =3D __clk_set_parent_before(core, core->new_parent);
>> -		trace_clk_set_parent(core, core->new_parent);
>> -
>> -		if (core->ops->set_rate_and_parent) {
>> +		__clk_set_parent(core, core->new_parent, core->new_parent_index,
>> +				 true);
>> +		if (core->ops->set_rate_and_parent)
>>  			skip_set_rate =3D true;
>> -			core->ops->set_rate_and_parent(core->hw, core->new_rate,
>> -					best_parent_rate,
>> -					core->new_parent_index);
>> -		} else if (core->ops->set_parent) {
>> -			core->ops->set_parent(core->hw, core->new_parent_index);
>> -		}
>> -
>> -		trace_clk_set_parent_complete(core, core->new_parent);
>> -		__clk_set_parent_after(core, core->new_parent, old_parent);
>>  	}
>>=20=20
>>  	if (core->flags & CLK_OPS_PARENT_ENABLE)
>
> [Severity: Medium]
> Can the error rollback in __clk_set_parent() corrupt an active ancestor
> clk_change_rate() traversal of old_parent->children?

Yes. I'll fix this is v2 but note that it can still fail if a provider
moves both the current and the next child, by changing the topology or
using the consumer API in .set_rate(). This is wrong and has to be fixed
in those drivers.

>
> clk_change_rate() walks core->children with hlist_for_each_entry_safe(),
> which caches tmp =3D child->child_node.next before recursing into
> clk_change_rate(child).  This only tolerates removing child itself, not
> moving tmp.
>
> Consider a bypass-mux topology where old_parent is an ancestor of
> new_parent and core follows new_parent in old_parent->children.  When
> clk_change_rate(old_parent) visits new_parent, tmp points to
> core->child_node while recursion reaches clk_change_rate(core).
>
> If set_parent() or set_rate_and_parent() fails, __clk_set_parent() now
> rolls back via clk_reparent(core, old_parent) and hlist_add_head(),
> overwriting core->child_node.next with the old head of
> old_parent->children.
>
> When recursion returns to clk_change_rate(old_parent), advancing to tmp
> reloads the next pointer from core->child_node.next, skips core because
> core->new_parent !=3D old_parent, and rewinds the loop to run
> clk_change_rate() a second time on already-visited siblings.
>
> Note that on a successful switch in the same topology, relocating tmp onto
> new_parent->children already causes the loop to jump into
> new_parent->children and skip any remaining siblings after core.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D3
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
