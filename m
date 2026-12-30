Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659457;
	b=mElWIuaeSg7379LvGvjkrfZXzDx0w8K/AtwkTnlm7hYltbdLyan0E8oGzGEhgiE/Fi7k
	 pzkHicHiVqKrjdwB9Js0PnV0WfmozvZulrS8qGVZi4dKYNqVM0u46AyhMOPjvFy0b6tIL
	 ij/4p2lsrDDZjEMQhd24GuQD6n1k5cmDORW4g33K4inEiouiRrak5Nmmpke98AGvLTDCK
	 5heDSLZiRVJybOz33FmUolrsnUKBqIeMttvnEyh2SdS7Fb+pDJDI9t1qraEKK1Op1l7Be
	 Zby4DyGkqjXNB+KmpvOYgNjCkvTgkp2aK3HfeB3TZkWt0CpJuqReR73mSFVeKKvaQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
	b=f2CU8snWVJizub2vEi8O/vcRsVAzD3EEl4ycnxvnlJ9cMlEAmCBEqhUns2q4wJ1ZGasQ
	 IJtloAGSVYKRVpqxphkW1p2NxP2jfkMyHd9vKhs3h5CKeSad6DUgvZqqG9TnaqocztpvR
	 xXYblRahZ8QNKzxzj838A7SYpxTRp16no5rhmyNBXzR2ZtFjlhJ8u69BS29bHtDQKVmTU
	 6Gn46JcF20q6LQC2re/YfWxVLy1ky9JB0yxn2vKNmKIxIgJIK57PNThmVeJc7WKLHobFT
	 eaZoBsTNQGGu3iC3BSiJd1YPHyvGCswxOAgguk+ukIptjpPi/YzdcLeeDnYFEJEXwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=njRdoOKc;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A57606A683
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 19:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A57606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=njRdoOKc
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4728271f8f.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 11:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659455; x=1799264255; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=njRdoOKchFqEdoqt2liA2LeswoPUA7iXYQ73efNjppQHWNeHCrulwgalpToKhpO4mG
         +Kgf7+u+xFpdjkpj4fhfPumOfXbKb9U/P8IFckn6l9gsii+n7mEQpC9mFIv4WP83fpEc
         VFKQ9V81pw29E5uo/eDK5vMFID/uz4xuHxU6uYfIEgV7XbSq/SLIn27vA7SqfLLM79Al
         G77aHqoH1PQxPRmysaUSowxnImVQ6OTlQ8N386dH64SD1uNAqItDTb3hCpF/bUdOyR+j
         dLowSI8q1xtiOBxVwqS1M6Z7amEOhyeEj91bfDNn+P6AwjwWLUhryTX1uu+i4j27ulYw
         yydQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659455; x=1799264255;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=reYyigZFLNKp+dNAUbXaQFDMWC2jrYEAU+vdrUpA6wNIQgV+Vt7Luv5q3SEApvwKpU
         wFKWRg7xEe7En/BcDzbzHJESdYwmFxc0tk9If0KJu42XvDIPTMa9ljtBn1EAblFUgcUa
         rdIk2bNZGZdy3lpvC7TFQ09oy3qTPAKXtNIIaJS8dlGyxzPPYH+UK4sAHtTgdL1Zz1nG
         dcgtPHfDI8JN0RpPsiOUwC05lFjvkqxrqBGZFcwKNk6y2dYk5NzbOEfejKj37AXhtmVE
         aQ8f0j5WVDtYxniZm/Uaw+E1/692U0WA3i2sdkbi+76SunBkeP02VoFWXSB9SuRfJ1zN
         DyAQ==
X-Gm-Message-State: AB4q+uG9JF1+5wKpK2MENs4PX9Jnph9JOjWZNjsMhVKqO+6FplpP5YWa
	XiJPbtaxKyphcxRPsSwPr6g2bC2pfLBXUGw51JBRmivGdG+gDzpsL9Q8CcWnfDZ9ox/BgdeoYmm
	ist2qVsU=
X-Gm-Gg: AZFdTZf1DZ/XZYxDaZrpCNdvilSbQa8KtIvRMtbyo+Qn9wC4NxjuJivjgAw2cSzq0Rb
	LsENsWcbaN5eWFOpvLjtALDn9AxAopPVh2B9jCPFD+PdEi/q16wExFDHmMufIDNx+d3N2E68+Ba
	FruQkC+pfwFRSBWTgMBsXFJWJ2dyHyf8H4tdnIC2fCbnug5CIBa8LurEgWAVIgjOwSoCffUSCej
	jTF4kYxETkouxLSCwfq2ag+spKnCa/w5ymmGwBXMN88CpwtGGcQkwxRKkt6zU+AY1rr0O+c00O8
	APCeGKM/Gtgu3Tzh8wiROJgjadgFwiJeYo81UCTcsCSADTKIGKpYGU/Ts7ROd4g/RreNEUsyGmw
	1qV77RAcVbHFEp189+HlB2AWqB7giSunItLnxM716w1Q2B8QqSXS0CyAfbOLSornwf6/JBQK5LG
	bRj/nQYD0tMVJYMfgVJcl2C4FwfOOfdtOks0vAnWoF6JWR71zU3JSsc7naWpt0zVIlzQW2rshSz
	gQ0MCAVpv0VZq3mRKlDRE1ZvuEehFW/qxmPAme6hIjhl3dFUyIt6Ix1DFZe3b+CCeeanzA6fU3k
	ad8Cup3qaob3B1joflSKC/hUNMnqs0sm//Ib9hSzB5uctQJckVH+ZMRGBZtlY1P1+lQWug==
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr43285611f8f.52.1798659455110;
        Wed, 30 Dec 2026 11:37:35 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm32275700f8f.4.2026.12.30.11.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:37:34 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
In-Reply-To: <sashiko-outbox-278496@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278496@kernel.org>
Date: Wed, 30 Dec 2026 20:37:33 +0100
Message-ID: <1j1p6ysgoy.fsf@starbuckisacylon.baylibre.com>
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

On Fri 18 Dec 2026 at 19:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] clk: wrong ABORT_RATE_CHANGE and silent rate update on
>   partial failure
> - [Medium] clk: __clk_recalc_rates() corrupts cached rate on runtime PM
>   failure
> - [Low] clk: wrong Fixes trailer for runtime PM failure in
>   clk_change_rate()
> --
>
> commit 2125a02a46c8d3066f3c34b829513c68aa52b026
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
>> clk: report a refused parent switch from clk_set_rate()
>>
>> The hardware can refuse a parent switch during a rate change. In this
>> case, clk_change_rate() continues as if the clock has the new parent,
>> and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
>> silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
>> POST_RATE_CHANGE for a change that did not occur, or get no other event.
>>
>> Return the first error from clk_change_rate(). The clock that cannot
>> change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
>> of the plan is still applied, and the rates are then recalculated.
>>
>> The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
>> clock is gated again. This has no effect on the hardware, because an
>> enabled clock keeps its parent enabled.
>>
>> Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
>> Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> [Severity: Low]
> Commit 9a34b45397e5 ("clk: Add support for runtime PM") did not touch
> clk_change_rate().  The silent clk_pm_runtime_get() return in
> clk_change_rate() was introduced later, so should the second Fixes tag be:
>
>   Fixes: 588fb54b0cc5 ("clk: Manage proper runtime PM state in clk_change=
_rate()")
>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index 16ca51eae7507..816a1d4dac6fc 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>
> [ ... ]
>
>> @@ -2549,14 +2574,27 @@ static void clk_change_rate(struct clk_core *cor=
e)
>
> [ ... ]
>
>> +abort:
>> +	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
>> +
>> +	return ret;
>>  }
>
> [Severity: Medium]
> Can this send ABORT_RATE_CHANGE to clocks whose rate actually changed,
> leaving their notifiers out of sync with the hardware?

Yes, but this is a limit of the notifiers. They have no event for a
change that is aborted while the rate still moves. A POST_RATE_CHANGE
after the ABORT_RATE_CHANGE would be a second answer to a single
PRE_RATE_CHANGE, which some drivers would not support. A new
PRE_RATE_CHANGE would offer a veto on a change that is already done.

We don't have a proper way to execute a rollback, especially with some
driver hacking the topology during the walk (like in notifiers).
This is a pre-existing problem unfortunately.

>
> If an ancestor under top has already been reprogrammed and a descendant
> fails clk_pm_runtime_get(), that descendant subtree is now running at a
> new rate.  This path sends ABORT_RATE_CHANGE to it, and
> clk_core_set_rate_nolock() then calls __clk_recalc_rates(top, false, 0).
>
> Because msg is 0, __clk_recalc_rates() updates core->rate without firing
> POST_RATE_CHANGE.  Notifier consumers such as peripheral drivers then keep
> timings configured for the old rate while the clock runs at the new one.
>
>> @@ -2629,7 +2667,14 @@ static int clk_core_set_rate_nolock(struct clk_co=
re *core,
>>  	}
>>=20=20
>>  	/* change the rates */
>> -	clk_change_rate(top);
>> +	ret =3D clk_change_rate(top);
>> +
>> +	/*
>> +	 * A clock that refused to move sits below a parent this change may
>> +	 * have reprogrammed, so its rate is not the one cached anymore.
>> +	 */
>> +	if (ret)
>> +		__clk_recalc_rates(top, false, 0);
>>=20=20
>>  err:
>>  	clk_pm_runtime_put(core);
>
> [Severity: Medium]
> Does __clk_recalc_rates() corrupt cached rates when clk_change_rate()
> fails in clk_pm_runtime_get()?
>
> Inside __clk_recalc_rates(), clk_recalc() falls back to parent_rate (or 0
> for a root clock) if runtime PM resume fails:
>
> drivers/clk/clk.c:clk_recalc() {
> 	unsigned long rate =3D parent_rate;
>
> 	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
> 		rate =3D core->ops->recalc_rate(core->hw, parent_rate);
> 		clk_pm_runtime_put(core);
> 	}
> 	return rate;
> }
>
> When a runtime-PM-backed clock fails clk_pm_runtime_get() in
> clk_change_rate(), clk_recalc() fails the same check, skips recalc_rate(),
> and overwrites core->rate with raw parent_rate or 0, propagating that bog=
us
> rate to all descendants.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-ccf-=
range-fixups-v1-0-3c515a04a7f4@baylibre.com?part=3D4
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
