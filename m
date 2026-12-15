Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373056;
	b=n+gXSfwOuCdpINGI2B+mlNrtinCtT4jO2f6RdrJR2Gt/WNtuIlzah1i9IPpKdCljwkJ3
	 pTse/buXPH7qnTl9SQ2KN6IH5Fxx6FFvP72fYRT8v+Q1s8ECvQk/sZSid+HmfR3OXz6Xv
	 bsKnA/0LPRq4y9Ntx4H2VC050JGq30sVeVv9mFTUKpKWmo0UQp9HsVjhPhShqKMdQr3eV
	 q78e/lProzIMHyjVH6jZT07qc8/tX1AOJVYLi14xdty68GgLBvoT0K1P7GJCd4hdKRYq1
	 yXe4OBwV9qGLOE7YNjxvfTCBnNkHrEUfD08h1n3H0coeNbAFR5xVlb7TtWeqcDXbblA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
	b=3wW3Ap0EbqtTbs2dNKbfLkkoS571tkRfsbCnqc/h7iDBGdBSuismWz1HGgYgwBFyftkf
	 66t2wiv3rb5E9A+N+/O20NFqbBuFD/SAKovLhRwugacRuZsGtdzfgnELp/o7yGst1WtWR
	 UI4+9CCySmTuIUZaq3C5mf7nVrAjCBNG543VTuccqxeDQ19EaxayQtaG/bOzrmomJBLa6
	 TSosQKCK6cvxty5QII6SrIonz6juv+4gQM7wtjA8M5mL+iiCRKJzwixLlscUmOGzromhp
	 PgzNLUFvmlPaDUQggur8gEKyTDdmse/HZr8z3vMNXUKk2MbEX8MKZUDLI/ICOjfO6JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IuycL5p3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D41606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IuycL5p3
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so1983525c88.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373055; cv=none;
        d=google.com; s=arc-20260327;
        b=eiWo2clmq/1eOfFrFvxgJL07GJrmL8OAZpappK5llP1mLwqOlgaE14V3XcF7o1/ih8
         egh2+UyzIBqfxTFPK1D40QjvKww6nDqRY8swPeUkNfbayGDczLkGjyzynnMvi3L4cCJz
         fMhYVsPKxuT29Rspskc9/3kM6zdTKJmh9mIIwe3LeAmi0suvjr0uoGDsKywHz4LL2VvH
         dT3TdGK99DsPxS4WBqg/RhCba1s2xDuPSu0PejrQB8ZG65YgUsQGsdpJcwknrprVYj8N
         U7TwK2H6Sit/x3tyE50nynAsdx8PIiKtDJfTStXc53nNQMNVDCzNbj/W7b13RlivGNfW
         K1fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        fh=0zVHGC//SC94CWFKHtFt4lnskmkXkJNNy7lE0FDd3Ck=;
        b=cPKU36b8+ExcDov8qOvNDWaAwmhOSrsvc8ys//7sYEZSlBKC9DJSFpYydUzsUfaAVG
         +l2qwNm2GxcqMzOoOsBWSnJyMbwbWOBvH07JjdoeejqD2o+dZBPVF3HPvjdLZ0bYgPyM
         bGO5Ppcytv3rGjxg9zAzX/rX0EuUlfAkIsyZFgiuvpM1GLYit+F0ztr4mRaBZnxUIIrz
         EXu1kDydIdx5979IflbuiEdepwEV87EyUsT2oG5K0YAi8FEtywNp5cM84nBKcKHj11yP
         t62fxXlyzTAiJZsAievVrOYEE1vCOZN4WCQSTmEzcUoXb25UmTkyckoORMS1qRHKN4RU
         GYRg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797373055; x=1797977855; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        b=IuycL5p3pbHIujZoR++cumdA7bSn7QX/3HWfHvcQVW8NbnjsaAkEUHygxHFa4hS2SL
         VKltwpEGXBZk9mirkquYTnA2v39JELVNkxtwHDmsBrRqeMGm9Fozg3meC2qfIqc0HuFn
         vkiIVzWNUoJ06SCQ0PJhvxZPnoVO/34/zFGgvn7QMk9juKHe105pY9C7Zoni1059RE3b
         0sFcWyaPUt+dxDwGOKAJoMnanYyw5ehvoLMUpFkFxebFfsBrt6jV3U0SbYlUbMwF8FqT
         1FaXGy1jGhbwR8Mf0N4Uo3MCH3mQKzlvEwfij0y+vKrsF9+6+vDcjci9TuxkgA5qNn6F
         h/Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373055; x=1797977855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqTm4mKAXt2V8trWgqSvpuTyyPMzshNcEbsDsLnO21c=;
        b=VTbo2bUZDCKiqyvMRd5+mBOIA734ov0TO7JkTyO3tEG1vO+WCmvZ2t7GPj16i+92nQ
         20g4jxZH7RL+8CXuH4n/OgShoug3yU+yUje2opzac9kx2TSFJH1R8ednFjnltaewGrcF
         WjDY+z/GZ9rP3na3cLTtYuJPiwBwCIZGOnRPSs2rbYDumHuFIqLoWeHevWtA4Ak5r8jf
         IkNi6NCuSeHR1FhdAivN5NqDsJODdWhITrz8e/rXiwF3NqNf5HxX0aTwWh+FFdePky3W
         oKd8KhyrehPZs9yYoAc0siOC1NvZUG8zpXovMv4FN6qKgOJxqZdOygE5aUuivyT3zzHT
         Mxbw==
X-Gm-Message-State: AB4q+uEozrMqywqgdH7mLy2ujutw6F7uGHjDzsj70oAxGhQj7XL7zn3Z
	UL9sYkUft3V+E5JSx8DKdgqAKVLGeiXLhOh2idRH6p883DhkN54HVrl+AfrZsz+V3+C0cNHHFNM
	WQnBDgngsgFj33aLcVCoZTyVOcZLGwlP48qW5IUWlUvEU8HyOe0CWHfVJOxI=
X-Gm-Gg: AZFdTZdE6a/pdT2Cw/aZ2ebDMeQ7fqMyZbRhyNtumI5TrilrPHXXag1vS979z149EaT
	zQBbxOfmg3R5rrcE6xrWhidgjzdcQL0NWl2Cy2p35ignHAOLeJZUj4uIkRHS2t4N3zH4w44iyn6
	dfSVe+hPIug55bD5sAHb5TuCWfuUGsjJohadMXVUcEmXTbWMoygdXnVK6N/TcjIZ6gNRbWB8y+h
	JXNRGHmLUkHIIwg/qYLuxUpkFKHGKbuZ7TzxRLr7t2vnU2uw+Qhd0qamwIE8vUgiU3PvSWYGxe9
	1SoNCWL7EXpzBE4Gf4JjBA0uiAHfl9E70MZwSTRULs4Vue6N+h4Rw66ZvgyyGUe5lznNGelZFcV
	XD6zKEhqstQ9DZkhHITeHJ+Y8QR/SJKa9y8AkMYVlUnYUs+2fQrN/0drC
X-Received: by 2002:a05:7022:b142:20b0:151:2e62:fe6d with SMTP id
 a92af1059eb24-1b85a85af47mr845594c88.22.1797373054160; Tue, 15 Dec 2026
 14:17:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com> <20261214230214.1487114-1-ctshao@google.com>
 <sashiko-outbox-269606@kernel.org>
In-Reply-To: <sashiko-outbox-269606@kernel.org>
From: Chun-Tse Shao <ctshao@google.com>
Date: Tue, 15 Dec 2026 14:16:57 -0800
X-Gm-Features: Aa3M54r_Niitm1J_E6cGiN_dKLfuTTNu9L3lpUwPDykV-F5M9QDdKrEEkPvs_NU
Message-ID: <CAJpZYjVPjT7-wTj8q0t7CbcaT5o0MHi=y1pLCFRzjLHZzwi6EA@mail.gmail.com>
Subject: Re: [PATCH v2] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:12=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf vendor events: max() swallows NAN in Tegra410 UCF SLC
>   hit/miss metrics
> --
>
> commit a0070355dd633cb096957583542cd95ee4826c26
> Author: Chun-Tse Shao <ctshao@google.com>
>
> perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics
>
> This commit adds inbound SLC read access rate, hit ratio, and miss ratio
> metrics for NVIDIA Tegra410 to uncore-ucf.json, clamping the hit/miss
> denominator with max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD).
>
> > diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.js=
on b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > index 9cb964f7c53d6..6e81834c14f79 100644
> > --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > @@ -760,5 +760,32 @@
>
> [ ... ]
>
> > +    {
> > +        "MetricName": "ucf_slc_rd_hit_ratio",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, =
UCF_SLC_HIT_RD))",
>
> [ ... ]
>
> > +    {
> > +        "MetricName": "ucf_slc_rd_miss_ratio",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) =
- UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
>
> [Severity: Low]
> Can max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) silently discard a NaN from
> UCF_SLC_ACCESS_RD?
>
> When UCF_SLC_ACCESS_RD is uncounted (aggr->counts.run =3D=3D 0, e.g. unde=
r
> --metric-no-group or multiplexing), prepare_metric() passes it as NaN.
> In tools/perf/util/expr.y, max() evaluates $3.val > $5.val ? $3.val : $5.=
val
> without checking isnan(), so a NaN first operand returns UCF_SLC_HIT_RD.
>
> Since UCF_SLC_ACCESS_RD only appears as the first argument to max(),
> ucf_slc_rd_hit_ratio then prints 100.0 % and ucf_slc_rd_miss_ratio prints
> 0.0 % instead of nan whenever UCF_SLC_HIT_RD is positive.
>
> Swapping the operands to max(UCF_SLC_HIT_RD, UCF_SLC_ACCESS_RD) prevents
> dropping NaN from UCF_SLC_ACCESS_RD, though propagating NaN in
> tools/perf/util/expr.y would cover both operands.
>

It's very unlikely to happen, since these two events are scheduled in
the same group by default for computing metrics. In this case, if
UCF_SLC_ACCESS_RD is uncounted, UCF_SLC_HIT_RD will be uncounted as
well.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214230214.14=
87114-1-ctshao@google.com?part=3D1
