Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525327;
	b=DGDiiwAIldup2zEDa7/WkcKzswEha1ewZcS9nE6Gk1PziqNdQS7yG02xXATxvcwfSniC
	 tKqI1kaQAmACn0mItATkW8piG/5t7AeArwrY0GYmADJo4e+Vit+glBQ6oj54xkcteDSy9
	 9nJWlcFvu94B0YIJ6Eauj2mqOpGttR4OLsjDDvRmTfcNj4aYEY2LHDFpwFuwE+rBgTGmo
	 Z4ZNWuySJ1qKA0M8tQOPYPMrWW4JiDHggVzmkKfeUsgUdO1cLKirTZtkOI9ajQVCPSyB1
	 RyJMaA9MeGw7KxVrTZruOP4arHhAu0jTzlWi6Djccb6eLSc7c4YiSJrdVMbLx6Ls/gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=;
	b=Lkc4xU0F0aoF8CfgkYGQSALmyDEwTA78cj6XzyKA65elkL8/NllWSo9nJV/8gsJGJv6v
	 QlFYdPyHTfZm7B69zgr1mZ4C3z0K6xTjdU7Kj8+DRtpPns/twChIdfOmTeQkEcWWSOlof
	 JflYqwJGdlQs2y9mEX7pwn6q5Er31ASEtEmKphseoxPJyLCtjzqbtddX9pyb4DVbOrNqO
	 U9qB/QQPCbazFbUoFeyCkVGYTCkrmoNdD4uJY9HUeXrhKU6zO5XxphRpkj6c7QO2IoC1d
	 5kqeHJOLZCQv8rG0nlzYCS8K2c7tOvqxXaMOjhBmfXs+zv68PDMfJmW0AsGjvJx9p0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDLCfLjC;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD9C606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDLCfLjC
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e07f81c279so758884b3a.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525326; x=1798130126; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=;
        b=EDLCfLjChpLZnypHNZQ4SWG0BuIQD1fOQ9LcE0XJaO3Ia2LlU6zqRzmKyvZW9EpPn5
         j2gHUuHsAYFwHhYsNH+7GYLlYi+U1+v3ddGeBOAFeYY5LDZmciwaywRYgMGiwQaoBa3j
         uOYMEcENeAuwXsKDyLncBfSBcYLoRaq3iASNVGpAFI0F00upL2UfHAD8iqRa7td/+YFt
         Z6AFbKwJ+UMQOBErsSJK0I7gyMiF1id4eyelbnZmpfGLUiwm+SpskQn1GQAxKgjrfyni
         11upEajxLRPc/kJmckE8SnObPOESS4+MIsnf7/N8sZvTY8ydZ/D6v8xktAYfCia7BhKp
         yO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525326; x=1798130126;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=;
        b=wChrGvI0LAFQkUZBRWwZbEkjSn+YNbrProZORGUH0RHkepXH0Tn9evg3K3UygBpT79
         wne0bAjwAkwBBDMjF+g9oNxKmAD6Iu7a+TkNDObRHi1ZO3pQcctSMW9t5g+TvZGq712d
         wQ8Q+2mk7XCiaSyhXag6ELwebc7tTPh+aPHyxymnBbiFRW1/inR3IkKxq9OSGYwzC62w
         TUTq6ZlIrKMcj/DCQg3wqV9xRjJELvr38+5CtOpgVYX7GrSDWpgQ2ya5L74BMbmgbXrc
         fKz0ABKzhDKbTejUniIrMfnj8jXcABW/qRUFA2ctlOYuRbo9Tad2o5KsGLbob8VL6Dau
         T5Ug==
X-Gm-Message-State: AB4q+uGCCMykr+S0pWs5gizSLVpfFOBhCmxNHMoT2bJDDcvvh38F29dJ
	sA/yRYZHBI9H7fr9gdAEZNQ50P5GOzGoKm5rdY1aGtNxvGcWjDR3BWTBN/GVYlltdw0=
X-Gm-Gg: AZFdTZcHHnulJdDwKQveBr5m8xU/9lLVHZXoJua9JWXj1AYCWiOIl8wJA+5uvLKQ1tb
	Z8O/Eel+QQRCQ0P4A8Y/ijSzHcTcOzpuJi+OaD5utBLBQeyi5al62nUv7WvK9a70U+nKRQLp1uD
	4PvTVIYRXcwRgSUacRyxAUoUZhKc933QXuL8v8f/XgID1u032SJYIW9BGJuDsklAp6cSWwRTwLQ
	NN4ukzQ15S3FSA3T0C0PACH6CkZMMZCkw/ms+9Eag8h/al4erH1/eh7G1wxMSzA9R+LdKA0dgRj
	1opEU5ksa4j+xGMbs4muV2w42cHxPutiyQ9F0gU7Rq82Cb05BbnhWnmLqXjra7iJvvnq7DiQlJB
	9l9Lq09gDOzYa170+02WjwiEzYL7CiX0Zqa7V0yd04ezsGw6TMAaTi06aY8VAZDwoqEo5uXcZjM
	WP+xOJ5rzTPk5J9ZoZInUU4YiY3Shgl5QtBUzEC4AfBwmTJIsmxOSXoaSy0TUKY8mypEoro4CXe
	Bt8CVLYSgV+fdWbaDRyQHqrU8DOEIXcz8ktRJr4jkyeDrjyR3sZffja+KefgrUx7XXPuPQ/tr4+
	QlLkfJy2Wmsd+d7ATBFeuyAwHnLFP1N3xIJ6Zj9P0Edym4O2jpAObsrc6Xrs1F1aHX0=
X-Received: by 2002:a17:90b:3886:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b96ffa9695mr2061311a91.45.1797525326350;
        Thu, 17 Dec 2026 08:35:26 -0800 (PST)
Received: from [10.0.2.15] ([167.103.88.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11061609a91.1.2026.12.17.08.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:35:25 -0800 (PST)
Message-ID: <3007703085dff759e988a4568fcd5301c017408a.camel@gmail.com>
Subject: Re: [PATCH 1/2] nvme-fabrics: bound ctrl_loss_tmo
From: Martin George <martinus.gpy@gmail.com>
To: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Date: Thu, 17 Dec 2026 22:05:22 +0530
In-Reply-To: <sashiko-outbox-274819@kernel.org>
References: <20261217083822.8174-1-martinus.gpy@gmail.com>
	 <20261217083822.8174-2-martinus.gpy@gmail.com>
	 <sashiko-outbox-274819@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 08:49 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is this description accurate for the current tree?
> nvme_ctrl_reconnect_delay_store() returns the error from kstrtou32()
> (such as -ERANGE) rather than -EINVAL and applies no lower or upper
> bounds, accepting 0 and values up to UINT_MAX.=C2=A0 fast_io_fail_tmo als=
o
> has
> no upper bound beyond signed int parsing in either
> nvmf_parse_options()
> or nvme_ctrl_fast_io_fail_tmo_store().
>=20

Both bound their values and return -EINVAL in the nvme-7.4 tree (not
yet merged in the current nvme-7.5 tree): reconnect_delay rejects !v ||
v > INT_MAX / HZ (via commit af904d3b2c6d), and fast_io_fail_tmo
rejects > INT_MAX / HZ (via commit ed666c3cbdce). The commit message
follows exactly that precedent, so the description is accurate IMO.


> > diff --git a/drivers/nvme/host/fabrics.c
> > b/drivers/nvme/host/fabrics.c
> > index c1a23757f642c..d89db7302ab09 100644
> > --- a/drivers/nvme/host/fabrics.c
> > +++ b/drivers/nvme/host/fabrics.c
> > @@ -1097,6 +1097,11 @@ static int nvmf_parse_options(struct
> > nvmf_ctrl_options *opts,
> > =C2=A0	} else {
> > =C2=A0		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > =C2=A0						opts-
> > >reconnect_delay);
> > +		if (opts->max_reconnects > INT_MAX / opts-
> > >reconnect_delay) {
> > +			pr_err("Invalid ctrl_loss_tmo %d\n",
> > ctrl_loss_tmo);
> > +			ret =3D -EINVAL;
> > +			goto out;
> > +		}
>=20
> [Severity: Medium]
> Does rejecting INT_MAX here and in nvme_ctrl_loss_tmo_store() cause a
> userspace regression and break sysfs round-tripping?
>=20
> Because INT_MAX (2147483647) is prime, DIV_ROUND_UP(INT_MAX, delay)
> exceeds INT_MAX / delay for every reconnect_delay from 2 through
> INT_MAX - 1, including the default of 10.=C2=A0 Callers passing INT_MAX t=
o
> the connect parser or sysfs now get -EINVAL, and the clamped INT_MAX
> value emitted by nvme_ctrl_loss_tmo_show() (added in 437e412b9130
> ("nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()")) can no longer
> be
> written back to nvme_ctrl_loss_tmo_store().
>=20

This is the intended trade-off. ctrl_loss_tmo =3D INT_MAX with the
default reconnect_delay =3D 10 is a ~68-year timeout whose max_reconnects
* reconnect_delay product isn't representable in the int that _show()
reports. It was previously accepted and read back clamped/garbage;
-EINVAL is the honest outcome, matching how reconnect_delay,
fast_io_fail_tmo and keep_alive_tmo already reject out-of-range input.
The lossy INT_MAX clamp in _show() doesn't make that value legitimately
round-trippable.


> > diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> > index 65850d38337a3..34ce2e55341d6 100644
> > --- a/drivers/nvme/host/sysfs.c
> > +++ b/drivers/nvme/host/sysfs.c
> > @@ -612,9 +612,19 @@ static ssize_t nvme_ctrl_loss_tmo_store(struct
> > device *dev,
> > =C2=A0
> > =C2=A0	if (ctrl_loss_tmo < 0)
> > =C2=A0		opts->max_reconnects =3D -1;
> > -	else
> > -		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > -						opts-
> > >reconnect_delay);
> > +	else {
> > +		int max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > +						=C2=A0 opts-
> > >reconnect_delay);
> > +
> > +		/*
> > +		 * nvme_ctrl_loss_tmo_show() returns ctrl_loss_tmo
> > as the
> > +		 * product of max_reconnects and reconnect_delay
> > in an int.
> > +		 * Reject values that would cause this product to
> > overflow.
> > +		 */
> > +		if (max_reconnects > INT_MAX / opts-
> > >reconnect_delay)
> > +			return -EINVAL;
> > +		opts->max_reconnects =3D max_reconnects;
> > +	}
>=20
> [Severity: Medium]
> Can 32-bit unsigned wraparound in DIV_ROUND_UP() bypass the new
> overflow
> check?
>=20
> opts->reconnect_delay is an unsigned int that
> nvme_ctrl_reconnect_delay_store() allows setting up to UINT_MAX.=C2=A0
> When
> opts->reconnect_delay is UINT_MAX and ctrl_loss_tmo is 600,
> ctrl_loss_tmo + opts->reconnect_delay - 1 wraps modulo 2^32 to 598,
> so
> DIV_ROUND_UP() evaluates to 0.=C2=A0 The guard then tests 0 > 0, passes,
> and
> stores opts->max_reconnects =3D 0, causing nvmf_should_reconnect() to
> give
> up immediately on disconnect instead of returning -EINVAL.
>=20
> Bounding reconnect_delay to INT_MAX or computing the division in 64-
> bit
> arithmetic avoids this wraparound.
>=20

This isn't reachable: reconnect_delay is bounded to INT_MAX / HZ in
nvme_ctrl_reconnect_delay_store() (via commit af904d3b2c6d), so the sum
can't wrap a 32-bit unsigned for any HZ >=3D 1. The same check rejects 0,
so there's no divide-by-zero either.


> [Severity: Medium]
> Can concurrent writes to reconnect_delay race with the three unlocked
> reads of opts->reconnect_delay in nvme_ctrl_loss_tmo_store()?
>=20
> DIV_ROUND_UP() evaluates opts->reconnect_delay twice and the new
> check
> reads it a third time, while nvme_ctrl_reconnect_delay_store()
> updates it
> without locking or WRITE_ONCE():
>=20
> CPU0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 CP=
U1
> nvme_ctrl_loss_tmo_store() /* 0 */
> =C2=A0 numerator: read reconnect_delay (1000)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0
> nvme_ctrl_reconnect_delay_store()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 opts->reconnect_delay =3D 1
> =C2=A0 divisor: read reconnect_delay (1)
> =C2=A0 max_reconnects =3D (0 + 1000 - 1) / 1
> =C2=A0 opts->max_reconnects =3D 999=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <-- bogus value for input 0
>=20
> A concurrent store between DIV_ROUND_UP() and the bounds check can
> also
> spuriously return -EINVAL if reconnect_delay increases, or divide by
> zero
> if 0 is written.=C2=A0 Snapshotting opts->reconnect_delay once with
> READ_ONCE() (or serializing the timeout stores with a lock) prevents
> the
> inconsistent reads.

Well, the existing DIV_ROUND_UP() already reads reconnect_delay twice,
so this race isn't new. reconnect_delay is always >=3D 1 (0 rejected on
store), so no divide-by-zero; worst case is a slightly off
max_reconnects, which _show() anyways clamps.

-Martin
