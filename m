Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820608;
	b=lWE+8OYKZ6intQxdhwnkTNT8gIzIpRH74bIHMLcJhrYiU1GcAl7cHqFwGirYTB0L3pVr
	 sDKWAedYmzGafhXhOuQdPuqk58e6LleWMskQOwZnhtDGYLGaQ/5BwPOi241ofb1UW0Yez
	 UxDXiFk2qQMdJn+pz9wipssebwdDpSX478N/VAv2LpnCre/R4z/ngdf6/zE7me5MkeaiQ
	 kzHTOA3Ow9u5+8wP4MCwYXIda0xBPOFioSNtxRgUm+VmCWADqd0Xk18/Clq/9u7JujUql
	 CQcIbkG8+Xf974o3U8eF9g9E2pVmwoi69Fi0xcbXg1KlNXIaKWKUkD6eyN8vMhEnSGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
	b=WnpF3gyAX34rNTRNbWM2YX3PeYx4eB2xrUSMUWezRbkJbUNbnYDiI1YZtZS4O7smD1tY
	 s3Vfrk4ImB8HyUeV3LAaVzmxoubQIDDpZ69A6JEhIP2RvXiFgWuZutHZMAuLO0+wY3kRy
	 V3InXsogNPezsVCMsbBgD/YN5Oqlcmg4NP50kYQWIFTHIjZCLXz6qQNWoZwwa9uYMs08s
	 7DOnEChDtJCnw3HnybkVEIgKOYhyirEV+Tt1w0S0WBD5ZicU1bre4RiwMPID7ExLsMuK7
	 a67EfpsyLioqg7TuKrJzpeNJ19TLx1hry3I+NU/T5bjUDFjzTqPRx+IzIoVKVR21BjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3mZOw5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AFE606A6A0
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 12:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AFE606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3mZOw5W
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4b563403c7eso183175fac.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 04:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820603; cv=none;
        d=google.com; s=arc-20260327;
        b=DH43MgGjACtfYS3q9oBplAzIkkCTePzowOgZFaWAfRJPFuPC/m+qHOocCfgfbBcdI2
         2yratpbcpHozmzI8e6sKlt2TGRaTz8CECqiOgpyRpDauX9JSWFzvoadv566FF6NJQ4Yp
         PtkePmiZgM2giVmiIfLZ83MiyNNzxMnp01AFMGQX6DR8ZUbSQFhEwkQr7Oxdv41L6PaR
         KesfgfOZ6/3ASbpE3hzk0W7pmYMzcLHAKvq6AwOlWnHQBBCfn2yzj3YD/VrZ6idBwoxE
         E2wMTI/K0LtRvQ1ZYSUVTnRWJScLUDbNOaU4QwMBEolFtNdj1SpnV16aPTnwF7bHiIXT
         G9ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=GA450SA+FDCbZyYB1CiVbI6G4KPtg9En+je0Ler2N1GvnG320O0M/jRBJ4nrsQVBQz
         0mIqLzJ/44chu2MA96WYJD5f9pUP8IwUSFJ9pK4m/DkGSWcfylXMu08uEdGqHwWNziEi
         Ak8d+ZdGgiZKYrCJ7XWPEmLymKpLwodqQ0xPgjOH2FGjSg2lOY5QnNlg5JsvVYAXbF0G
         s+6XnOeTTyFKdBy1QGt/FuZV7mPw4TERuPsFffd4o4veI1uMOZNdLxcAD3aXZ6nG/8Ar
         Laj1zCtSIU4FwbIIkTpSMfxqPwnAFnxn+uOgPovGSKb9ju7O1y8JksASnlNziA3djMpv
         G+ww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820603; x=1797425403; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        b=X3mZOw5WzAWjMW2hKbr5YuWfBrEsBL0co5SjpdEvWFd16QNul0lekz/uL3Fh8PplU5
         77/soJdbCmuwAkgmpZx2gUJpc0JJFOU/rXmI9FVlESIOBzzJsFys1bbJBN5yChm9bnva
         g0RiQRiIMJ2TAN5ArQiRuCrtaj6VkPyBmWNjGwVBKen8LEh3DBVPTtqJ1WTawbLoNo35
         bItrUSnc+xJD5rHTQaZ7e8rfk8jLpBK7DJbSh3aaSim8ddGw2AQVEaEEVw3+OjE4vgl5
         wiwG4wnr2YgsRTIKBCtwjd39bk8Mu9aRlNHb0jI0aTuYpGrxuR3tLqO5lbYAO8H9hUca
         cukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820603; x=1797425403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN4UwQRRKjY0hOAKmlGaVwEwpbU9rQq3CVmEmmqf5qo=;
        b=17w55gpPErxe+YyVPArP5lSsZp1uF34N3d6+uHvvZj+MzklDjjjyEagXElhqB0v5xk
         C9cvZ4xxccunVmi+swILRK+Cu+epaWqBi1vZ2bVXOlFKzafGxNuhXjbgHCYb7YWquABZ
         ofMDm9JBhwwAXsGHmhipI4Vb101P74jFQ1PEVgF53pSOscotgZIUwSwnI4c3Bp2SgU5t
         ldUbcU96yGN7O6OCAvpSYov+HNNI3SCf+xiS9FFgNKdD1moCY0R7Ms4gSYXaeYa0xXRv
         WoYtHq3DaR/LBd2i9pbUmFIhI+PSK3uxfGOir9cgK7zIc/lMqcS4oUgUN5EvxeI6te1b
         S0BA==
X-Gm-Message-State: APuU4Z8J3bjyKTEGM1MMdfHoKf8Cuz4k2kGDEk6EmtElelVQ3g9Zgf8A
	uHKGUPAf2GZRW90zdvqB7Th9oCDgvxI58pWAfR09KFFlcJeqZBL/ISxZae/E10IuqMshz64UFn8
	ML1rGeq/50D5pOP64gQcoi5o1cbh6xT1Osg8jyXs=
X-Gm-Gg: AZFdTZdbKHtgBWMLhTzttux+Qw4Wl9IKiz08qpHwGB4MMOG9mk6bTt8BfTt+UU65nXj
	EhVA/11RDRswUf1FHATjmKdv8zkG1MvhITDzIIcsRArk+5NumDfUMdLzEZUvJjwt75WmcQ/Y5xn
	aK+bwTt93F8QhgCezibX+kEETtE9RizCCyp9GuNR5LN57rxxi83TU1Ed7M380ZQ/E/OI3MxqUy9
	KtO1cIAM9Q9JRQMqyIqLBJo3nHAvfEfKeHSwTEXzFiM0LZMug6iE2mTqiV+XddCsWet5Hg7kjs6
	ACYWsY65bgRoTOPjWhzogZgoWeQI8YgmttozyfiqpCFMxF6LwBOCt7uVcVVqpQtajKUrf1bi/9n
	4wAOLZp1OrCLt/BM8tANpUnUGkg7Pnxpw3lgjGuU2IXbuTkHSfNxdu9ykuN81dC0Do/FHHg==
X-Received: by 2002:a05:6808:309f:b0:4f5:98d:d1ae with SMTP id
 5614622812f47-57f93f6f369mr2081943b6e.55.1796820602021; Wed, 09 Dec 2026
 04:50:02 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 04:50:01 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-258092@kernel.org>
References: <CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJPGBJh_GCg@mail.gmail.com>
 <sashiko-outbox-258092@kernel.org>
Date: Wed, 9 Dec 2026 04:50:01 -0800
X-Gm-Features: Aa3M54o6IEWpYftuWn_CbRgfKEyugZ2AIryLw32wCTbMY4gwn8bvdUJu34qcTOU
Message-ID: <CAGKCzNBfrtn_qZmXLxAErW0C2nCsMWMfwAePDGHrmwMVnKrEMw@mail.gmail.com>
Subject: Re: [PATCH] x86/kvmclock: Preserve the scheduler clock across hibernation
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hm yeah. The resume debug message can read the new clock with the old
offset. I=E2=80=99ll move it after the offset update in a v2 of this patch =
and give
folks a few days to review v1.

On Wed, Dec 9, 2026 at 12:05=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] x86/kvmclock: kvm_register_clock() logs before sched clock
>   offset restore
> --
>
> commit 81330b49062cadd8fe7b2116439dd77575590448 <(757)%20559-0448>
> Author: Brian Cosgrove <cosgroveb@gmail.com>
>
> x86/kvmclock: Preserve the scheduler clock across hibernation
>
> This commit saves the guest scheduler clock before hibernation and
> recomputes kvm_sched_clock_offset on resume after re-registering the
> primary CPU's clock page.
>
> > diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
> > index cb3d0ca1fa225..77fc35f764815 100644
> > --- a/arch/x86/kernel/kvmclock.c
> > +++ b/arch/x86/kernel/kvmclock.c
>
> [ ... ]
>
> > @@ -202,11 +207,13 @@ static void kvm_register_clock(char *txt)
> >
> >  static void kvm_save_sched_clock_state(void)
> >  {
> > +     kvm_sched_clock_saved =3D kvm_clock_read() - kvm_sched_clock_offs=
et;
> >  }
> >
> >  static void kvm_restore_sched_clock_state(void)
> >  {
> >       kvm_register_clock("primary cpu clock, resume");
> > +     kvm_sched_clock_offset =3D kvm_clock_read() - kvm_sched_clock_sav=
ed;
> >  }
>
> [Severity: Low]
> Can pr_debug() inside kvm_register_clock() log a backwards or wrapped
> timestamp on resume?
>
> kvm_register_clock() writes msr_kvm_system_time, switching CPU 0's pvti t=
o
> the new VM's clock, and immediately calls pr_debug() before
> kvm_sched_clock_offset is updated.
>
> With dynamic debug enabled for kvmclock.c and PVCLOCK_TSC_STABLE_BIT set,
> vprintk_store() -> local_clock() -> kvm_sched_clock_read() subtracts the
> stale pre-hibernation offset from the new clock value, recording a
> backwards
> or unsigned-underflowed timestamp for that message.
>
> Updating kvm_sched_clock_offset right after the wrmsrq() and before the
> pr_debug() would keep the resume log timestamp monotonic.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/CAGKCzNAPwjOex+WC-n8eZmZwyHCo59ZMH69qY9HyJ=
PGBJh_GCg@mail.gmail.com?part=3D1
>


--=20
Brian Cosgrove
