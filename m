Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838329;
	b=IcjkgBSjC1zUFIxm5fLwVLPCqjb4O9iugpYSSQ8RMv3d1e8S/mDFmayK+G5n53b452bM
	 Kn0BnpbcYrcmtWrTqolvAsBy3CiRI8+yn+P5AnnH9+jDjQlW7Y47H7eGqcoqMIqWOtJrp
	 zVfo+lsWpBZ7P5STNuwGYBHn12nIShKEOZq5jCzqquhQalY+wDdqNXrYMngaIwiU/sisc
	 eVoEyy9cXVF+Fwg6Nif3QZ8FI9X4zQkFPImZ7CPXFdhIKvTRkS+SwOBfhaSuQrrF5fjo0
	 SPO0RuATkZHb4pBwKVhAK+DHE/AEQPFKY4pUtUYZW+sRTiNUtR+9GTuvTtMu/Ce4m5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
	b=5tLFC93gApoCrvFEamoDyJYj9u4biJBthZ0O1ZvPnee6zrQgdR9mOzHA2ZnF5jCT6z7N
	 Xi2AyDzvav+3RPuDEZwB497GnF5wh9GaNJNAmE8oADDGDKNy86bfa+I/jON+ezySiJV6s
	 KtS/Mh/SNXad6wGbxFsoPt9+OTTqAsFe7Cai/+jzSN/KwmBKnq8Rasy354lfJ8iCWvg76
	 uL1ICkvCySv8Bjjum4G/LLQ4S16i2NzuQT8tiXM7oSyX80mq70WQ19VI1pYtvLc4vX/xV
	 l0m931/oVXz/VWNXWu+G7S1oeGp8on9E4Yg8TJ1AnY1OZ3sisRcHUajQzv8VKoRS18Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i6LxlTPl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFD2606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i6LxlTPl
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso190814266b.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 09:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838327; cv=none;
        d=google.com; s=arc-20260327;
        b=KqqcTLT3sxNCsVgibp/yKwb61Z4+KJ6ogRZZZ92t2LTOkPWRb/7RzGS5gXwor1pSdk
         cC7wNEAbEMa9iPnm70bAd4T3/QMY8BSsUVmfzwX4fzv6FU5YZ+T0cVhRd5n2grjiyMQB
         Q7SvfbBdx4TgrGmHC2uw0VQK2jhzzqqCdS/FxvEcdQ5MgO0rLJYul/JZl4RZX3ANecKZ
         q4gTZNENzTbyUz0GoR4wSSNrNIjtVJgwrqdjgrGPQL9iMdEW6J2K83eD/EMQQIveSBnj
         hcReonxViTXztkQe7lA/9APcLLiQ4qc5LlC8W4/WhOOD7a7LxCdUB0GdRRH1GoNv5BuM
         LdRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        fh=P1kRDTrKixWuiBozPan3scyQ1h4p1qCX6YUXtWHFTsg=;
        b=KDms4YMVnxR3lsPA6A3PByp5Jl4ogTDVHaRLQnLzQ7zkUYwS7hbtbhPMWcDZsXimok
         I+tVpUUE6+NGczawqR8aIHRi8osu3NFQbCzuobByvxS8bzBNw6hpGlhIS+oziF4R5bCq
         CYmG+339A0lIJjHoBlKGezAKzaM4vS6ija8RiXCYEUHDFaTMrz68eNo0z9vOebjs5VCc
         tcYXN/2tiwoYiFESvWyIqs6+p+9e5MqSg0eTT1biuEp8HrpYYl5ZiIHh3MvPXhRG00F0
         BX7QTKeoxIW3j6OjUlYrG3NBZHhjyhi0yGZIAjk6c0GdmqnhnpZCMdGs4fCy3p7vgZfM
         otPg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838327; x=1797443127; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=i6LxlTPlNrV5y1eSdDKBcwrG64nI9PU4yfrMX0l7JK23zJrYlTkulJyQ//ksKQ6Awz
         gMtuI3rcaj1huUv2/DExJPyIw2SFcT2sAESibaHJuD+6XVzyB1fEe3Hr9mtcDNixPbXL
         D7rF6XpwBBLmOq7i1hoiXN8TjqlHkY4CRQbP01bDBiCqAnzlHPQ157yyRIcV9VO/Tih7
         g8oJdbpJwKxxOW9S+3joJjH0KhhiyHcv15f356GJYdvAPFnJQ/bdNjKksgyoGBC0ju0J
         1BPCdECw6b8epqz64wp4YdjD5bcoA+15c6Q/rycAJuWEJ+Mn/8sTCzfBqo9rXV4O/M44
         6dxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838327; x=1797443127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zu3sXaptHtvaoLsjuAd79iyS6OgjCr9QMnK8GQdmEfc=;
        b=wa3b6xxQJc5mwW60hsalf/TThLuaiXz5ALm4GyEOaBRZI4dxxjHgPwd222N16DcolL
         T/W35CwUx8Fq+vT8Rzo9iLyp/irXnaVLGOrqWkj67jSGyLW46LkB0QxQoHQ0yU6eWkFf
         XmdCQJ+us2bBTjZRoYetIArT3/17yldbxfP0RNHa1SG7JPqaqVPegICU/qBHjZhRQ90L
         GdIRFmqS0rieF6/14E7X2jAwlGwReUhiCffyVVRelkUTmu7ZKNZ28S2mhWAAl/GBMCE/
         5dMJ2XJLaXKpujSn5JI5IYNL6SQe9Q/tFg5oVFOZy7Js4pjhrvm/LGPX+OeCLhteSxq8
         yYKg==
X-Gm-Message-State: AB4q+uFe9kRgUqLCNFOk8ctYI+P+j4KG5UFVXdXUqwQMpzZPWrACF7+k
	EWw3kAa/MQ6bfc0/KgwVhDBMnx/9rWZanTuZPiqwuIj5KjoBGQr9rxMArKA4t1vB9Q8KKge8/ip
	NOJ30Y4LAR8O3f/dC8MwcAnUcqIQzSltt/JnA2S/pZNw2++ATi/rsO8eBHx4=
X-Gm-Gg: AZFdTZeBucWL0BdKoLPmLAkQ1jrDswTEbZOZLzryGesMmUYr7+JOTquIiaIc4E5QJst
	2olQ9UVWewQXaz9a/vzlcxt5eFYfiKmKrzJqyNu0S32r3wlECgoAaq0MNDMfCTHVX67m6a7iGT0
	ONcNucVVL74kVLkeyfZE32vUZ398Q5Szhm0TZYJlzp+BpqpBVrTYnZVCdmQjh0V4aIjBtqtVw94
	rbmzhXIjrLyI/8eclKXo/x8aoVaBwrW52qd+rVqqdhRU6jiIoLT7JLX/k9lO9/+PuZNAPgOQjns
	tUmcStoI6VN5VunJ0oucH11hxQtmC4quFd+hQGx+6Vyn+im0nmjR70DxyL+amD8cAZn9mDjfZKL
	eVgOWUb7tVNuxKsTrow1BZtb2G6V2jaqgz/Hc6gf2eeN5Zz/DkldMDerLfQNQUsxmKtU2MSAL3g
	WdkNjx9FFE2qCyLRVgmlRVcVwb/s1juPmui7rHtTznAfK7tS0CuyWdExam1iV1dGw/hZnzxHxEq
	HxdzebOgGJSu8zJwwLjsH/CkgBGDLxE8Q==
X-Received: by 2002:a17:907:eb06:b0:c55:8f9e:ad18 with SMTP id
 a640c23a62f3a-c55965bbc23mr187453266b.30.1796838326415; Wed, 09 Dec 2026
 09:45:26 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-9-jthoughton@google.com> <sashiko-outbox-259200@kernel.org>
In-Reply-To: <sashiko-outbox-259200@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:44:49 -0500
X-Gm-Features: Aa3M54osf88nE0Xx-jlRmz2nZRSHosyDyhZ2PmU4mD82WaMsspTVdgxFVNFbaSY
Message-ID: <CADrL8HU2XkchWg3dVFi+H4AyZhQ7FVGA9nUKc4nbJ4xf4eV=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:54=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
>   helpers
> --
>
> commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn on more user accesses without an mm
>
> This commit adds uaccess_without_mm() checks to strnlen_user(),
> check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.=
c
> so they warn and fail when current->mm is NULL.
>
> > diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> > index 61055cce3f421..1738abf9a6131 100644
> > --- a/lib/iov_iter.c
> > +++ b/lib/iov_iter.c
> > @@ -204,6 +204,8 @@ static __always_inline
> >  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
> >                           size_t len, void *from, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       if (access_ok(iter_to, len)) {
> >               from +=3D progress;
> >               instrument_copy_to_user(iter_to, from, len);
> > @@ -277,6 +279,8 @@ static __always_inline
> >  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t prog=
ress,
> >                                  size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_inatomic_nontemporal(to + progress, iter_fr=
om, len);
> >  }
> >
> > @@ -296,6 +300,8 @@ static __always_inline
> >  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t p=
rogress,
> >                                     size_t len, void *to, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return copy_from_user_flushcache(to + progress, iter_from, len);
> >  }
> >
> > @@ -451,6 +457,8 @@ static __always_inline
> >  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
> >                        size_t len, void *priv, void *priv2)
> >  {
> > +     if (uaccess_without_mm())
> > +             return len;
> >       return clear_user(iter_to, len);
> >  }
> >
>
> [Severity: Low]
> Should copy_to_user_iter_csum() in net/core/datagram.c and
> copy_from_user_iter_csum() in net/core/skbuff.c also check
> uaccess_without_mm()?

Yeah probably, but I'd prefer not to change net code unless I really
have to. I'll leave these untouched unless I get feedback otherwise.
