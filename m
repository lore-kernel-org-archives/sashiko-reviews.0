Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315266;
	b=Sa4qNW+P5FmrMUDgssDBUs8WkZNCQgzJvfmJB8Lv7hk1J4Tcr76aSD468EIx5YV7TeJW
	 q6SwWKUfaHwe9CZkn1wkpKlQKDSkK6Rs5GOAPzqdMTFKGWEnpiob+uWFN7tqz71BoSUES
	 iEAuCrHgrIjGriIdp+p3kvCgG+D3ygpmKeQFK/bBZeCvFFb3NTAuOuIBK4Sjc+oAhviQ0
	 ZhmfLMNTGpSS/Qc5SEMVz3xWbuikiYL7wXGj248svHp3CvDJpGb+sgaGg5uKcLmXyapCR
	 llaRkwtcXVEbmFKjjFNpwUNd3YC+lfB8sVu52YeouFsMDWnmCeGlMJQb7xXosxNMICg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=z8JkxaX7JxqlkqMUo9IjzrteaooADY91jcaLbQCI0VSoIsQB9AxooayDbvvG220H2DL1
	 3OvzzckZpL55gakYEIyk9Chw2jrM9J0PTUEuoCod1OaE8cH8omy3CzoxmgCTn1aEJf5t+
	 u4wVzHmMHQRJmN9JJDWErt1C0ytlSvea5hz3/DcqVZE2wxRltR4tD7hP/V1mX+0jGPcBn
	 eHKSrH0mlphZtXKGbRHRoVwImJt8B5tilaLlJYcNnQhdYWPN4MhhPwQNGV8Jft8hn87li
	 KheURjw+sqAiHcUWbTCXcs5FfqzjqwPya89RY4uaqBfTAGefKQbWsPXJVnhR50jtUeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ghT/hko4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A90606A336
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A90606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ghT/hko4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so7948866b.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=ZkoulB7aUZdhl4t634PSO1s00hrYweM3MbDA9f+ava7/WeKxr5znSxXHO9E0UTgYjJ
         Du/d67RRmP3cSYgFkhZjJcwbq850gSucoHZbfR1ir7wjV2P2Zzv/eT800leXw019k+zm
         VCAnd0ATouBQ2fu9/7qXeVh36SII0yZ/lyTV40zoBmhNrE43mHZlq5vil9wPdo5LzqDD
         nQXRwILzeRPXdL9rsKVsUU8WRs1KbWccjlB6IqmH3b5teEfY12kap7xtCSlcoYryQVJI
         sYGO17dK3RJP6pcRpdB3OPOuRxUFt1mQ90E1IGVYo54N0qi+o3ROsMi2InrxNXCFmzut
         aEOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=3h3yWqDgKJ1KKwUxr0MYfJ+dgJPdKgZ0YgNCOCtyPAk=;
        b=gND2Qp75k6l9qsl8HGgi3lUATa2XeEKvLYcQEuija+OVf3NTehr7vpc0VkRAEr9irQ
         9v3GIAzRpXcCb6vGBGRg59hUn3q8SzujHHtzVWLmSWnHddsbZ7L0fJ0VwF3qpFbd9CA9
         3H3hFpsBBJMpLsJPQH/BVDO5zHEEf4qVKiFPyA8njgWFZ1i5SiViTcb+qknMoVVjDmcg
         TVXq3J253zd9Gb85pl8x4n9yxkPUk1/ho7Vo0kH2QzDmvDj0pgp64SL6xJviHXy/TnvJ
         16Rvp0pUd8+hZGs2vBY9jd+d5gmi+rx19JIJafpqAxfD2Ge6CuPgMsA2l7GoaiqKyVgT
         8Hgg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ghT/hko4pHnokQ77bEwUJdiF9UYb89vHsGs7RmYvAUeuyo2xyhDt19rePbUjUxzDlR
         4Kc8MSkOm2aXvu9AYP6g3ihVazvydr/Vn3zhsZ9pGl9cH/2fNkb3hQfeMRWG/hSWakyR
         wY7hsQwA9Pi4iqTvOLmPQYeMhuCWjVhee2SAG9E8MjtrtxmDwUU9dwQUHS+c0r0P8AKb
         g8Ur7Rst06nKJL6oSIWVYhgDWTsV8riukIpl5kQGc5xBKLskdSARh3bI7+qJ4BQ6Kz2d
         tAkBxh47xvyWCHyGeSL12vPiDnNgHKdLLYY65d/ViPHJcNbQg4jBymM+jF7X4SrjR/+2
         yfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ltMp84ZhYL1x73fZmOQAge2Dpox9+dIvWoRDuLz71p/JJ0JCLIuAOwgpHE/NKM+AlE
         g1Qc71ZtS6Dv4oZ/TuFLXjxo2pJYcywtYQikfuk8VoaOQrkENOOLNZuYNLmHhmtkL8Su
         DPk7nFRebBe+8Bzni13BMAKAoNtn26ucLcnS7PCRB/nZJTw7kD54Nqrgq241u5MGShOW
         abho4HuYbIGd4MBAAHKAztauotv6ecJQg0hYYOWiJ+9oAP70uLNGYLUOs96rf/hiTudT
         rp0ob6l91W7DFuNd1VFVKWqozbG0tkqn+Mhw/csRx4qp+ETQH+dKHRZANJAqMRWMlUUI
         iboQ==
X-Gm-Message-State: APuU4Z83fLgnvJ8gCFHVwRQLpYmZ98Sc1uISz2F3IVOt8TpHkdkPMWbW
	emBONyXB2ZCoyX141DJQTYmulFHOB6C/kzM9QVGj5fti172Ees5TtTXEv51jNEEMJK5Y5T56BmX
	l+77xk9UpyLMqNBB6S5TWSRG6j+vtm7dP0Nm0ZoXWHwXQsx4ahECjcomUB+o=
X-Gm-Gg: AZFdTZfizTLM5yCpdyLNlJdK+JPymn06Xfg4uD7v2z0+F6bbYgj41TlfS5SUwCLQvcw
	lkOtF4S+Q2RuxS69y/lgoKfp6ZpM6RC8aZ5pwYou+pLOXh8s4p2kblkDUz3aOqBzV+ZIXaEnLGS
	b+WxNnkKFBgkXsHzdF+lSK6EKdtCt/in2bsQHe7SdCFMoq8s3m2HIX/cSvaZ8lN1Wm6GodauWq0
	Mv0K/egUBx+xMRJeLQh1GfwzjXz1UjQozkunX99q68Mg4LYo6H+urd5NhuG76L6R7liGs97CEzl
	B2/kE08EqQ7GeJbCAG1egRAhUVvcq88kziYyMTI7/CQxZH5BbjTmts/PkMk/Pzpf6mhzzLBwSsO
	jctln3NRHL+vbXeq2L3Nh4Gy/MXlW43CJ1qG4gM5VEdzXTHlMY2Tr/iMMg2CUteOruf65k7wEZf
	waL7U2xNsXsJKx7Kti78++7MY7CyewPWQys+ck3NWGmSCqyZ/Nyp6JzkpZokn40aNX/afECjtPv
	ESjP6DOVjY=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)
