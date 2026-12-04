Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378375;
	b=I6Qflu0ZOkz+ldKGySrfG4CaD7CbdB4kSe1bD7XoOrt5Inuq+6lfb35Ky75/XhuU67gL
	 dRTJ1kLopiNbLf/2VXFMRFn9D4oo+wXbU/isO6pR9F2gCMaLHdUMdIGWph4BRiCW/cv2V
	 pHcmeltGV+gDdDn3nduATfHy6ODRjU/obFeGLvrVTnXW21xADcZytPSAw2AnFh4qHjKAF
	 +QNc7gW4zhW7l5y7kHuBiemULD/eYFFIccA+hZKRTNKcnWgHlOZQoluFNC6j1A5nWHRER
	 L039KkHFgsmLoS7X1xSCXw9fJMbd4ygt8VbwfncoE+BZrP+tgBpoQvp/daoQz0LGK8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
	b=ZPt0XZB1hTBOH9a1FCSWLc2Yzcq96BLEcwX3yS2+HooFlmmSKT4iHchPHuEJp71T8ct+
	 qoerPa9Ue/boBLF4oJ3UF+jQiTE0wqqbSX3BTtZ8UWOwjxTPzaB08Uzzdu5xGM1ZSH/U7
	 E5V+cIxy5L2PNQYAKa5jgbccR+IB+XVa8dYVG2XM+SnedgHlR+BfZM5xZ6A3Hwl1xn3e8
	 XTg7tiveZtrZ8iZA6Em6IyEL9SfmLki5AQgwYVPmE6g2uPjPXMeysNuZ1pVrcglcvdNkN
	 9JrAd+ZWiRNb+SMoeFzTx4H5qPOrM78cruERVxLw2PiTTwXOkQMOyp5xPEDVVmrPIew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1cHNBN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F05606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 09:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ll1cHNBN
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51d158acc6so158944966b.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 01:59:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796378374; cv=none;
        d=google.com; s=arc-20260327;
        b=Hy3S/wCXGpZTniI+rqqiKzl2WmEos1Lt43PJWRZMOO+x/3hx9ITmw4EFp+mW47OlsK
         TF9lElyh6oCjGq07ObNiJMuupi+0nmWqBaMrYmhJ6RH/oKrsGpS05aEMPommCRAa+qcD
         Wudi2rE39zLAhbM6z7GWlqge5HXFlaABt+uHONNm5Uj+uqT5EiCSEzVbsIy9h4+71N8I
         nkIgEvg1TnjluMNb5qqsRG8dPIpIRBDerphAeW4s57DJeCIBEJEoCBzlCHMMNmgv5PAN
         OTJGPlKigRH2TR/60LS0oCxYsrz+kdAVO9J47ZS+peWB3+jXVgw1m5sKsTl9qcFaMj72
         F8GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        fh=PORUk5EaEEpmJhF813gnekw/Dwh7f9UCiHaGrU/dmGA=;
        b=lvihx8CNuWIhd9ZOCD7xS4y+WjjmX7wq56Dp698nMSCimXQnR2TJ7st78mnJUNeXLF
         1Rn+RYE57XYVovbOJO8HjJFz4F3g5d8wD4Gav4S/aj4lWXWJ6U5sIJYzDgu1aaO8Wcuu
         sDmoXHtG2Wa1Pasmn+r8CzuwKJe6mhwckbs8rnoDYUriEiq9/sL/DK6A5rJuy+JGYNOV
         iQAY7KE68q0v7tz6usOb+su6WonZBGVw4IZgfJCEyxUd29HB6uf5Vve1xs9NC4yYmq2w
         W/7vJjqJllFM18WO+dVQRUMqjpwXumtJQsm0a5o3MvyY1kB+R28AvA/Uj8CeePj1eTxx
         sP6w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378374; x=1796983174; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=ll1cHNBN3kBSFGeoDYhBCca+XrLvsm77Am3HfJdkTriI7f44hsByodXVtkk3CNh6eL
         XE3w007zejUQ1ZVRUx8F3Ojqk1Qsyky2jNUo8lvisnxF988eAMkvG9Ai0guKSHyBzymJ
         Z/oPPODEyCBalp28QwE9JxNkJQJeNV8U4Y0nNLUJIZc3yRvchvpO7xPdf1AErUTsMuGz
         s0V4oAfUi71t8oxYK2elKIUJfbfBsMpazq55VyWwnEoNmHWvcI+TbZ03HWCP9K6VCVw3
         2drw12NktEI7DU9ELfL7jcgEhYs0eMxaoGw/Y29Fv0XiquDV4m93POLcQ7xHAfM8If46
         dQwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378374; x=1796983174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=hI8ZDn/ft1I1MvrEsHJKItst73cL1gMNW5ncBigfdafpR3EPeY3xoQKlQWke7Wf7tC
         sl55DQH3KW0JKQVEtk+b9DK52f1+FxNc2jF1VXot1a7Hk0ez/JrBMsBQUdOHnQUB/4cu
         0/RMOTWyYpEOPY5p4ZHDTUAcKXXdsYkr+TqerbMC5T4TmdKmh5AdAFBFiNdLClhZlSzt
         E+A+7QlykS3nhD78GO5sRaaoyVRjhm1T6vGFpsk+P3XyE6556dQdJ2IUCC42aCtlTm0D
         jYfYv6+SAkaFGlWv3frcyUP+LsVogVlbl/CbKDe0yLaz31t4oE1FfXjVl9wwudNQTHHT
         lYng==
X-Gm-Message-State: APuU4Z9+imVs4Ko4aQetnNlp9YnZdnsqaE81wcAeyHkSq7tKQI28tcva
	cfElsELuwdKeIyD7qed1RigBk3shXpcYhHbY8hCz+Mj1fYmocsDJwQ8m/I5zvLZjFQTYQ+K4yI2
	HoE0OdfczyUTf0+HhbS4su+YZRuyniSDRYhfnhuE=
X-Gm-Gg: AZFdTZc2zVcYRYoyJLJ8w6iMcnp/Ll6uRKvl9wSLDKh82f6Z07rrlJMckZozUnCkxSy
	DhEuLPxUvhrcbw37mGOKktO9zEgVpAU8o43tmbWc4A0/u97lM1YssaWPga+7E8LP30BGFLLLB+l
	PqBpKrlwYsCzeXfEpjMBPppU3mXehfkwVldm4WkZ04MbNXltqsHmHtCWB2mqLPHjLNTHn4rZaRL
	73M6IDVrmdDAZ0Tf167+tzml9aMFEzuT38PMpTlcVY1iiaioH1xA3ZNCQeg5rsrdL9rymAMIx2+
	wXZBDhxZ1KnAsWrWjtK9bUm3JP5reQzOCl/mD7hJCpgZ/IqWFtCsofbXmFlI7J3pcpSivysnhvG
	8auZmkjmog7kNbeAFT/+uuz/zU3h21NpmZNjB1NYSj9mgzIQDp4WzPAs3yLkmPeHlEFmpztE=
X-Received: by 2002:a17:907:73c2:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c52621f7031mr108073666b.26.1796378373564; Fri, 04 Dec 2026
 01:59:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com> <sashiko-outbox-248490@kernel.org>
In-Reply-To: <sashiko-outbox-248490@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 17:58:53 +0800
X-Gm-Features: Aa3M54pNkOqtUDal27se75CaoPHIKdWQeYSc_4YlkEmmWXEJG_OcgAaSU4Jfct8
Message-ID: <CAMgjq7AGyVcxwsurhLRfLr5XS2vO5TA_h33R+1Mk2xTNy-Y+Lg@mail.gmail.com>
Subject: Re: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit log wrongly claims eviction callers hold LRU
>   lock
> --
>
> commit a5317d3a157c2dedaaf6eca7c4f4d2e09112b99c
> Author: Ridong Chen <ridong.chen@linux.dev>
>
> mm/mglru: skip the flags cmpxchg when nothing changes
>
> This commit skips the try_cmpxchg() on folio->flags in folio_update_gen()
> and folio_set_lru_refs() when the new flags value is identical to the old
> one.
>
> > No caller relies on the full barrier that the locked instruction
> > implied on the skipped path: the eviction and isolation callers run
> > under the LRU lock, and the others (page table walks,
> > folio_mark_accessed(), lru_gen_clear_refs()) only care about the
> > resulting flags value, which is already in place.
>
> [Severity: Low]
> Is the commit message accurate in claiming that the eviction callers run
> under the LRU lock?
>
> evict_folios() drops lruvec->lru_lock before shrink_folio_list() and call=
s
> folio_set_lru_refs() on isolated folios before move_folios_to_lru()
> re-acquires it.  lru_gen_set_refs() and folio_migrate_lru_refs() also cal=
l
> folio_set_lru_refs() without holding lruvec->lru_lock.
>
> The change itself is still safe since these callers work on isolated
> folios and do not rely on a full barrier here, so the commit log could
> describe that instead.

Right, just another commit message nit, I can improve it a bit.
