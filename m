Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292359;
	b=zs5YU5FygGXC70T3YryiQRUVkHPEv9Xjgdmxv/0XQs0fJjnv2R71ZuBiDv7LictZR1Q/
	 H5WhF+aY4a6VAY0KCLcxKo493JXOyOETzbTTWmIpO93I76LBNcINWsrMnrLHD5UEQgLv1
	 GQYxxntw3Msv3HfmwTAjgTjEuWsl6MXgeHryTojvkAJwHb3eDwLAhZA2Ygwg1v2qlISwM
	 s/LOruvTbJhjAFym4CuIQT/lkBRTdy2R1nvVEdD5sEE9/T5rL62No2tMSEEKdr/Pa7bZU
	 7ihus7dAliqwzNpzBG/XWbmWx3nDUvDhJA1RjWRd3+kgiqsjl0ySWK9+JzgJU2SHZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
	b=iQI0FXcv+gP6ZDUHTySt1Xxn2etajQbEAqofbF1ZZ+Pdw+W/Dy2W/9sFZ/55z3byoJw3
	 n8zPDqFqrMAK9/VarXgm/vVDye1GXTTWAozo/tvzp5YDH0vmt+ILKm/qeWy4L7Uh4NmUL
	 m07RuGaxRPIsAriFNXTmJbjuD7G+QnGhghvAyGB9FhegKRxnjK4EdsVnSuhlZkKTNx5fs
	 3+xnc6HSr2EtaX8lJX06gju1EsX2GRWHCvgqaCBAxSfNTiT07wY5UpqKwT4Mgjh+5a3k/
	 WLKy1Wph4+HkqQKPlkUOISQvcKVFIKEmXxfIhDz7NyImy95hqf1CN5AZd4duCPEoNqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXKS5k8K;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B201606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B201606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXKS5k8K
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so3670979a12.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 05:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292358; x=1798897158; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
        b=DXKS5k8Khxqi6a8GP1J+NQ3GrceO5HN5bcPxXDsWfj7WEFq42oATjnPCgE5E7faHgB
         jWldZ5TJmR9fzG8oOBhevSCpwOM3a40q5VSLYPop/ZRuWKnTxjPbESqF2T2S095SYAgY
         /f+xCxODB28CZDq1oQeMunbGhT5QEf7CKAIT/khCpYWy8cmphAabNYHRSxoYZFjkOLlk
         S77c2a+Grw3k5yT3brHAUzZiRwHfeQlXnnDlXvKlcMduv4K/2nGjayPryhesaiGgJJeG
         /t657YX9G8CFY+0OtPIhG7VdKn8hHrFZJ8TrgYjbhdTc39Lw80HaZcoBFcgtzLpP9cOF
         iZvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292358; x=1798897158;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9nybe9Nu0KC0hyyOAmRspEiuiqZ6HExkwUJEfTBqmn4=;
        b=Sf+cPsI6NnuUIdmeGjTDzlU9Zu+BBY+c9mzm6dUHR/MgBVKRyItkN8nC1fPEovgQLT
         W1n9ULc0aRtFpCzrJm9zJCUPCjPytNrQwmeE50WAujHvFC8w5RKaAfXiJfAqW0EbHaRA
         okdhkDRVUauDP1KZQBxcAAks5mwdARkIt3qHP7EHikI061qS6RZjrTPMQ09IFvq6Hu+U
         e4j1ZH5SIhpD/SuV+TtJCzG50ULHtM6wMEbJQUFOYtXXntWsZivA+pebEhy+GP4/SIaX
         SQcDYkwm779fTVHoXVkHEdRSstMBd/EVBcGg8Dk6UJSbtT4l0nEfkv89k5s2MkqUguhz
         3ZxA==
X-Gm-Message-State: AB4q+uH9B3Qbg30lRhW0DTeihb1K3Azz16Kwhhc0nZXPZYn6zERq7QDi
	zvbiM6CMOO3ImUWJxj8ugYmjczzdXjCQamlN6AfztiUGaqxE/s8KSLR2
X-Gm-Gg: AZFdTZf3NCt5XxtPZpSdkl3Isd9aI8ok0q3qycn6+o/xKWUqrUgrYjx8vy5nW2cer/J
	q4EmAgdflnrKAZrAD6l7uQ1vM1toHZvOwtuLp+StjMFx9ovPYXC7uO+7YSltVpDG8MObYPcKR7R
	6/MjVaPJtUQf+XFx4O9ipTUEGC5Rtd9bDsZXZO7NajHX7ddt778gr0qDWTwyuD5zCPQtULyA7SQ
	Lgeuva4kaXYaoCD729xxGuaVYUUSd25f/ukLSjkHPKZvOLM331T+fQQwoqMQ3cc1xwynT1NOOn3
	w469epNCCBtIPW/spzeoydoskKf8m+6kh8dDP3lWtVDvbZe4cho3hRrQTWspqyvTZ0Wa4MYb2z2
	8KmysrvCOt5f6cjasFbeDmgytQVQxo9CW5cMlh97QmcGjtzp+IvZxxbkSD9jzcvi6CT2gKeVX5J
	/XljPxPwOm06xRC1Dk/Erdrel0L1Tr00HZuqsMYmTy/95f9HnxxWzl9tX0AuBb8G/dlNmMPQzxT
	T5CUjnDYo/Jx8A3QlhnaxAj949MEXOVmCFiZIqWgEFvD+HJaCkJJ1OGhQqcbLoLD0u3Ns3iiil1
	O9gOHabCLmHAyJywMQjvzTVw5djqiBSKiXxVbqFJRLlX8Tz2CV2v3CjbhnkAQZo4nA==
X-Received: by 2002:a05:6a20:3c9f:b0:425:9818:60a9 with SMTP id adf61e73a8af0-430dcc3fab3mr13920623637.14.1798292357808;
        Sat, 26 Dec 2026 05:39:17 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce476c7079bsm1288783a12.2.2026.12.26.05.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:39:17 -0800 (PST)
Date: Sat, 26 Dec 2026 21:39:09 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, Vernon Yang <yanglincheng@kylinos.cn>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Message-ID: <eae7391a-adcb-4ac1-aabb-415a69786a7a@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
 <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
 <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
 <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zv3yhcOtBcWq=c7eCuM6vT+XeM+5o8nxD-72nxyPntUQ@mail.gmail.com>

On Sat, Dec 26, 2026 at 07:51:01PM +0800, Barry Song wrote:
> On Sat, Dec 26, 2026 at 7:27 PM Vernon Yang <vernon2gm@gmail.com> wrote:
> [...]
> >
> > If we also want to fix the pre-existing pollution the folio's memcg (on
> > a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
> > simply send the following fix, so that it will also be easy to backport
> > this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
> > aging series. Do we want this?
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index ca2b39ccb1f3..6a89fa7975ea 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
> >         lazy_mmu_mode_disable();
> >
> >         /* feedback from rmap walkers to page table walkers */
> > -       if (mm_state && suitable_to_scan(i, young))
> > +       if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
> > +           suitable_to_scan(i, young)) {
> >                 update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
> >                                     pvmw->pmd);
> > +       }
>
> I don't think this fixes the problem. We need an exact match
> (`task_memcg == memcg`), rather than a descendant check
> (`mem_cgroup_is_descendant(task_memcg, memcg)`).
>

OK, since we cannot simply use mm_match_cgroup() to fix this, I do not
recommend fixing this issue in v6.1~v7.5, because it is not a serious
issue (The folio's memcg will scan this PMD once during the next aging,
where young == 0, and then it will be automatically removed from the
filter in the next generation), and at the same time, when adding the
cross-memcg aging series, this part would also need to be removed.

So let's directly integrate this patch into the cross-memcg aging
series. Thanks!

--
Cheers,
Vernon
