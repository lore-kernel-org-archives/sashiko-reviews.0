Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271832;
	b=ZebTamvijewTt6mYwysbAkNIpP4rAG3LU1uzwo8iCkVdadrC77U4SPedaKMBYsezjqIF
	 1o1FoGjWRCEGMFchuaPVIolJ15O4uioA5QpPy0uf8ZdN0ctQ5KY22PY+KEp7khn/Wd/gj
	 dXOMEanvdZ81zqJIqCHwO+shNJuS2pOUneLnr7R4FUe5xeAink1e+9hH/1KC9NnyK92ne
	 EtYXTJ1PecCOmigHacYVv1R8Z6J78WYns+9oJ231xNTjDn8FuTtG83u3IGqxqStXyyr3c
	 Ki+xQBDWG29PHh7qx/hQYxtGocd6kXW+mhNrDD4MOhMGSjzHd2Y0nRBlGCjdZaHSt0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271832;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 References:User-agent:From:To:Cc:Subject:Date:In-reply-to:Message-ID:
	 MIME-Version:Content-Type;
	bh=FO3MVIyg+QMiE0rkaG/CaA9wIbUQG5Na41SiP1Z8UEY=;
	b=qulJiAJdECqB47dXsdeJKKM5ll9F9aRsxu0gTBf1gj+I2kZjF/lApLGcHh9U/R0CplbO
	 K/ZXGTsOMvgQPis7minWJiS3QAkkAE16fb1WkCK2Fe9ig921W9HqvPEEYK/K3J5ozXWJp
	 7o7MZBWerus7nSwm8XhuSltdzJ2OFojCtj5AdcEXGq7jFLE/fdzRL+2HO2CZyLP6TQsbT
	 E60nwKYn53aova3ZiM4a+VnJorh8LEK8Hv3kGKG82WKkaY6jiO95yG7w3RM1IBmpnDxWZ
	 3kPI+O40++J5ilQK3ZHWz674wccWYklVaNKAOn47HaAsU+pjCAkv/V25ot57q5lNGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Hk6xxddh;
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B6B606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Hk6xxddh
Received: from mail-nwsmtp-smtp-corp-main-37 (mail-nwsmtp-smtp-corp-main-37.yp-c.yandex.net)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id B6A90C022A;
	Mon, 14 Dec 2026 21:10:18 +0300 (MSK)
Received: from i115078296
	by mail-nwsmtp-smtp-corp-main-37 with ESMTPSA id FAcHSV0VTGk0-UOTQDYgW;
	Mon, 14 Dec 2026 21:10:18 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797271818;
	bh=FO3MVIyg+QMiE0rkaG/CaA9wIbUQG5Na41SiP1Z8UEY=;
	h=Message-ID:Date:Subject:In-reply-to:Cc:References:To:From;
	b=Hk6xxddhndkmnodCNF3puCWFQQFIjKz72ExduU7TtWq7T5bvMPXjG4wyBNgn5T9WQ
	 vR24SmRNT5fDe79j+WzZRmFlXODaBU7PCg/7PbgiLCMm1DoM+p9D+jDWQAiuGZQD44
	 Qc986HQ10cfFbzo/mrv4NuHWYHfXJhXsK+HtSS4w=
Authentication-Results: mail-nwsmtp-smtp-corp-main-37; dkim=pass header.i=@yandex-team.ru
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
 <sashiko-outbox-268767@kernel.org>
User-agent: mu4e 1.10.9; emacs 31.1
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
To: sashiko-reviews@lists.linux.dev
Cc: Ard Biesheuvel <ardb@kernel.org>, Ilias  Apalodimas
 <ilias.apalodimas@linaro.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Javier  Martinez Canillas <javierm@redhat.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime  Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona  Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans  de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah  Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v4 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
Date: Mon, 14 Dec 2026 21:06:37 +0300
In-reply-to: <sashiko-outbox-268767@kernel.org>
Message-ID: <86h5gf91iw.fsf@yandex-team.ru>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


On 2026-12-14 at 14:48 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] fbdev: simplefb: AB-BA deadlock on -EPROBE_DEFER after early
>   aperture acquire
> --
>
> commit ff5bac122dfe845475322e1f30a173cf4e789057
> Author: Mikhail Rudenko <xyzzy@yandex-team.ru>
>
> fbdev: acquire firmware framebuffer apertures before mapping
>
> This commit moves devm_aperture_acquire_for_platform_device() ahead of
> framebuffer mapping in efifb_probe() and simplefb_probe() so each driver
> claims its aperture before mapping the range.
>
>> diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplefb.c
>> index 60e5dcec201ff..f682ead384bf6 100644
>> --- a/drivers/video/fbdev/simplefb.c
>> +++ b/drivers/video/fbdev/simplefb.c
>> @@ -599,6 +599,12 @@ static int simplefb_probe(struct platform_device *pdev)
>>  	par->size = info->fix.smem_len;
>>
>>  	info->fbops = &simplefb_ops;
>> +	ret = devm_aperture_acquire_for_platform_device(pdev, par->base, par->size);
>> +	if (ret) {
>> +		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
>> +		goto error_fb_release;
>> +	}
>> +
>>  	info->screen_base = ioremap_wc(info->fix.smem_start,
>>  				       info->fix.smem_len);
>>  	if (!info->screen_base) {
>
> [Severity: High]
> Can acquiring the aperture here introduce an ABBA deadlock between
> device_lock(&pdev->dev) and apertures_lock when probe defers?
>
> simplefb_clocks_get(), simplefb_regulators_get(), and
> simplefb_attach_genpds() run after this point and can return -EPROBE_DEFER
> on Device Tree systems.  When probe defers, really_probe() runs
> devm_aperture_acquire_release() while still holding device_lock(&pdev->dev).
>
> If devm_aperture_acquire_release() reads ap->dev before a concurrent native
> GPU driver enters aperture_detach_devices() and clears ap->dev, the two
> paths lock in opposite orders:
>
> CPU0                              CPU1
> ----                              ----
> lock(&pdev->dev.mutex)
>                                   lock(&apertures_lock)
> lock(&apertures_lock)
>                                   lock(&pdev->dev.mutex)
>
>  *** DEADLOCK ***
>
> CPU0: __device_attach() -> really_probe() -> device_unbind_cleanup()
>       -> devm_aperture_acquire_release()
> CPU1: aperture_detach_devices() -> aperture_detach_platform_device()
>       -> platform_device_unregister() -> device_del()

This is quite non-obvious, but looks real at the first sight. I'll think
a little more about it and probably will do as Sashiko advices below..

> Both simplefb and the native GPU driver hang during boot, and any later
> driver acquiring apertures_lock blocks as well.
> Moving clock, regulator, and genpd acquisition ahead of
> devm_aperture_acquire_for_platform_device(), as simpledrm_device_create()
> does, avoids publishing the aperture across -EPROBE_DEFER since none of
> them use info->screen_base.


--
Best regards,
Mikhail Rudenko
