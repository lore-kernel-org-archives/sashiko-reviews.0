Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907557;
	b=cfGOqQyDEdkoPBlOMeqvQth3elHAkIW06ZUYdHdS29deVcUrfPhNnS90i4k+mGLNa1xB
	 /AI/C0Mhji7k2zLa5FrFWRIMbP40qBhKnaJ+8kBN6pajXlmxpOtN6v61mq7D7XOV4E6Vl
	 atGUAT0oclctIejGSdAh6jBevyCeEJVBFzHOjr2PGhQxSOoBlokbbuSamt48UjZjx1l2y
	 h/l4+rQteudtprjwNQ1zyg6/pKekx8+jkwWz3WFFs3LdaCpyGjoLYsI8EnrsmY9qgyesQ
	 5td9peBnSvSAOezTaksGk/3Llw+Hk8Io1n8TWoFn675QJonHbglVyjiNPkWk3ouzMHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
	b=dLCbrj8MFtTePf2tlT5X5QjRngtCyHLh6NXC63CJISzwkDmuKpqjf3Gpk1Y6xD2V3wRn
	 i2rF/y3hNsR9ISbq+Y1AG9oAgC0gWad5FF/8GEOdn5gc4uZxQAJ01n/yb4SObEoQhr9mw
	 /RO7s5aqr5saa9utp/X7p2ydGi3DCyrrkMA/xqLHIE7eyaN7vAwt14r9/6I2Dby6K8wBw
	 eJ4dHURH4Tb9lkEameNncLx6zUzlpcXrCB2L6/NoNbDD7m3Uh0ocI9GpZwBbdQyEzsNlR
	 2LjnyDHiSu93evXJlYX+IlEs/gggII268lrELfJNGa27akrZzUaZK2Lwd8G91ez6zrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtZxKq1U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD5606A333
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 02:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CD5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EtZxKq1U
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-5178bed2d64so131021fac.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 18:45:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907556; cv=none;
        d=google.com; s=arc-20260327;
        b=GpILAPhrJZncB0fq5ftBtJjEbWc7azhdUegxbl4rZohqXBPHpOYgQA2Necw67fO8l1
         U86b2BtLJv2nJGlGGabqLao/BAzA0p4KvXrDewlLg/lUecwg9W4VQs6DkRDAT+d/0tQC
         UVuUcS1BT5F5A/+/CCqkroCfO9lwyaFixmh31MNPrUPgJMO2GorGnxBG0+RDP0AYnaQ6
         2ROU88VJ97lWuGrhPAr6SjaDZD4GxCMwdJkFyWNBCSBx8sQUgmhylY7uWvuoF3usKobW
         edUnUXfOGOc6kIzjOdrj6mRHbeFRsEUszsLYMlOK3a78WARWeXHSL8RdH87gOgD5AtbY
         I4Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=eNR4ojr/M88D2mZ30Dj7D1ZM+kx6FheTxyj/JBtCssa3ZqN+/AAcBK0R7ZhrpLhS3Y
         6XIDuXoxuf8Nw3AQMkvvdEBxa2iK/Ck+Cj1EtnhGnUhj3Lr56HOMkrK99sMylKHQhoJE
         U2qHEV3YHmfWKg8ZDagbq+jCMHV3fldYgQGiu49LkfWF16fyOHn7lHIzxazan/QIX5fH
         xF1EPsdz8VeKOovTrEW/Yp5+VCfhNq2Q3vXRi06WIpxtZoPlfRDzwc3sOE2crMp9fWRk
         0Hs9w/z9lbG0AHqnZgpySZyw0izo/8VKXmavHuO8BHHB5slZDfsbJWO9dHkE+bl/m0+z
         eCUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907556; x=1798512356; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        b=EtZxKq1UD5/82Ui0d31LkX8kWsVhB2/BRBJRvJ7PqCSRMuEA3G069h1PCcGdeEfvnS
         bbaz9Hif4cJ8RM45lqZfPhOnMWxkAHHWKOpbEBHe/FJBRdokGqadhl7vO9F2YcFOGc+P
         90ZdOE4pchc6W9TqH3WHXfXmYwUGzw7HheK+7mzbNk7Q1yCPdG2tk434IUTAZ30EHctb
         xdY4vu2Me9KdpeiE+j6Rk0nLabHu4FKb7Z2fNBF7JNDZEN5CErahIcI0vKiKrhZKcuvE
         Rxg6U0b9DyNLjix7abFZHpv4hE8X+/thgpLUfAgvIOY5i8BlWSTjtW8S6f7tAIJ5QnYd
         Q/bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907556; x=1798512356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        b=c4NEPawd6q47XmDJeWw7soU1Gg0Q/5dEko9o3alCyCQ2AF1l2RpBsJk0Cq+o7uBiXq
         9AWCRpMkxUyn6lXYG5Qqj0ikEnaw4vccs7PhkkyylWmON5Z4VaNZspjb8kzF1pc0/X6L
         6oVL5gN6LrMqepS3yQTOIR+nKFCYXzXliDlUfiU1S403WbpdyB7eM6JUo4bbNCTg7Lj2
         DybFcOn4fNHmL75/LmRs9LB3GXXM0n4BbpHkElXPbbusMhU+EYV7FLTZiScCMGUnIIFO
         5Q/lZg/gaYg6AjHsXTnQdpOsLIwzIaHxLrPqtFDrWtqJAjCde0gYvg90MekF56pZvSql
         /tTQ==
X-Gm-Message-State: AB4q+uHTdGC3ZkI8hx13tcFi28hDyo+cwEAjlL2qMyb2A3s2yZPbqKBZ
	E+IP1wypOU66cmh4DOozsbUE7plhL0PrlBUucVihuKSxexxeF20Y28f4hNkCSm8DMUclJUTycCV
	PgcWYetbpvfetuzXwLmjD9gGqu/e6MGCjzE8smxI=
X-Gm-Gg: AZFdTZdQPHoi3arL3r210z4eRD2arj/Hmq1wIdz88hBnsTqfK6EQ2u0AqiUJH4XFkrI
	GChJQVUuQalnYdsRM/Yj8BZ5J/CT+ZDTPueLh5SQH+/YFtHHHLARyc1Neu2Wq6fy064MfVntJqd
	25VUsVtAD3Xf/L5VRCBHeYg6ocPEQPq9+0xwAEWlSxq8ZiMwY+c5Gm9gTnVTMIuByNLQdyLHEOg
	DerH34qYuDWP7MWl0fguisfnsNBuTtTd+9NTQbJ+sagFgEPlggKpyUJCIBDSQI+PhEiE+DI3P+L
	LvkWYRkDJtieNMH4rsYVtYNydzLzyeQCK9ZHq9H0kFxvqf/yO5t7ZiOST3ZXRRVYIMnKti/Q20k
	HfsTPAcf803CbKFuXcl8Jg2ngRYniS+Ka3v97ZOfY5GId52DH4XvPrrzPTkJLYErBErYaPKW1Qa
	zwC+2Sq2B4JeRVrQ==
X-Received: by 2002:a05:6808:1905:b0:4d6:90f3:74b2 with SMTP id
 5614622812f47-5899e1b9d54mr583235b6e.50.1797907555741; Mon, 21 Dec 2026
 18:45:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-7-priya13swarn@gmail.com> <sashiko-outbox-283618@kernel.org>
In-Reply-To: <sashiko-outbox-283618@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:45:44 -0800
X-Gm-Features: Aa3M54o2ZGQO1ujN7KBdYtwMF8imR5EXTrMb7Vy-tt2NzjXS_5gllcMUN-708Fs
Message-ID: <CALwH25RhNn3CaQ0DNv8S+L+cF7yUBefSf2AUpRkUouWS25OBdQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 6/6] selftests/bpf: Test ranges of callbacks,
 ctx fields, rodata and stack
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, you are right: where bpf_jit_bypass_spec_v1() is true, as on
LoongArch, the CAP_BPF runs get the ranges too and these five subtests
would fail. v3 wraps the __caps_unpriv(CAP_BPF) __failure_unpriv
annotations in #ifdef SPEC_V1, as verifier_passes.c does for
string_at_index(). I will wait for the CI and other comments before
sending v3.

Thanks,
Swarn


On Mon, Dec 21, 2026 at 6:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: missing SPEC_V1 guard on unpriv Spectre v1
>   failure subtests
> --
>
> commit 36ac45f175517f6970ba0e4ac7c1cfebe9fb9a01
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
>
> This commit adds verifier selftests covering range tracking for callback
> indices and array map keys, rewritten context fields, rodata lookups, and
> variable-offset stack reads.  Five socket tests also expect rejection whe=
n
> run with CAP_BPF and without CAP_PERFMON.
>
> > diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools=
/testing/selftests/bpf/progs/verifier_const.c
> > index e118dbb768bfc..6a54a2ef57361 100644
> > --- a/tools/testing/selftests/bpf/progs/verifier_const.c
> > +++ b/tools/testing/selftests/bpf/progs/verifier_const.c
> > @@ -95,4 +95,32 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
>
> [ ... ]
>
> > +SEC("socket")
> > +__description("rodata: read at a variable offset gets the range of the=
 entries")
> > +__success
> > +__caps_unpriv(CAP_BPF) __failure_unpriv
> > +__msg_unpriv("invalid access to map value, value_size=3D64 off=3D255 s=
ize=3D1")
> > +int rodata_var_off_range(struct __sk_buff *skb)
> > +{
> > +     return table_64[entries_below_64[skb->len & 15]];
> > +}
>
> [Severity: Medium]
> Will these CAP_BPF unprivileged subtests fail on architectures where
> bpf_jit_bypass_spec_v1() returns true?
>
> bpf_bypass_spec_v1() returns true whenever bpf_jit_bypass_spec_v1() does,
> even without CAP_PERFMON.  On LoongArch, bpf_jit_bypass_spec_v1() always
> returns true, while can_execute_unpriv() still runs CAP_BPF @unpriv
> subtests under default CONFIG_CPU_MITIGATIONS=3Dy.
>
> With env->bypass_spec_v1 still enabled, rodata_var_off_range() loads and
> test_progs fails with unexpected_load_success.  The same applies to
> ctx_pkt_type_range(), ctx_vlan_present_range(), loop_index_below_nr_loops=
(),
> and array_key_below_max_entries().
>
> Wrapping these __caps_unpriv(CAP_BPF) __failure_unpriv annotations in
> #ifdef SPEC_V1, as in verifier_passes.c:string_at_index(), would restrict
> them to architectures where Spectre v1 verifier mitigations are active.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.41=
67978-1-priya13swarn@gmail.com?part=3D6
