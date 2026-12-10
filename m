Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940171;
	b=iqXs7IcW+1/wbN/01M99n4sbS7ROYWWT5X2PXlhLhpzkgRkwEyD87YivHIXZ5FFaqWPT
	 ZUFT9c71RCTgGtwYoZYRw2Crc+8khsEehgdpukYfO6uAivO1V1+M+0kEFnAwlqYiqQGpa
	 Di8jOgs9PtmK0grVvuCeFokv9YAvWf0iM/JgSlWZeOjFUVM4F7VzjrVLYuoAtSMt4D+M5
	 TKTfnOAuHlXe6yagW1BywSNimcGwAWNoI5+MaDzeVhWF2CSrjVxF/Iw+MHE55RwNL1kKK
	 aiNHuZ1Cv6LlKcUDjQm8kqO8ON0CE6cgta1xmuCScb4jrzOeN7FZbxYtPOPqABrb25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940171;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:Subject:
	 Cc:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=mg1TU0PncvjLyxeU7OK07qL8y28+VvNd19681kwCi0g=;
	b=M8aF2mBn8rzwpwBp8UpK5cSjo7fxgETqZVZcgH75sJbRhoxAmS9xiEqFisrJPCdW/+PL
	 khxZCcV6cdTzAZrEGU5ERogNbGxG+jOxDvkTT6bpV0ebpCzrpu+q2tiniKHskc3i4ap03
	 mjkdNtcUM0YWIY4qmt1Jop0tgY11I3k6iw3YMaE9OZ5bkMaYfK/5QsWK4xHSis7gWEajq
	 Hrh62TQPFCv2QlLBkpPrXvK7w1LId5VvYoKwF4JMngnE52neJLcd/nRUPb+LjBLXBL+hm
	 msKbUGZjAdLHIlsY74D/4W57+LFmy1GBju89SHvLmlk03sfXFkGeQOuiXr5dc0iSG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="ebqb/olI";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A430606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 22:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A430606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ebqb/olI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E078DC026E8
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 22:03:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 27E0D60861;
	Thu, 10 Dec 2026 22:02:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4098F11ED136A;
	Thu, 10 Dec 2026 23:02:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796940164; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mg1TU0PncvjLyxeU7OK07qL8y28+VvNd19681kwCi0g=;
	b=ebqb/olI4TzmwYFdSSrs2R4J7bm541R6JpXZ/rmwK90cQC7Ac8+7QEKkSLORsoRfCtOrUX
	JtG5miCEC2+m6/suJmcdZ9zmU83jT4TBlAuodYZBYoBSoe3cWf7XH7bdYPbhXuR+bl+AQu
	GA6U9unKfFsfr1s96tSyTfiy0Jg90hHfWsdeEznrt+PeMpRC/CZeMCWh/mkj7np2iHYE4A
	ICMRws+phIqa0h+2PZdbL3sP954+HJWVfedgbn54DWqbIeJThMh9ieNCexnpEZ69HYKmzL
	TYHhOpGXH0Rdd8WtQtNdzgZ7ucl3iILn3B+cSDEe1HmqSqIstpeXc+MWNEKnNQ==
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 23:02:43 +0100
Message-Id: <DNHE4IRVH7RF.3B4E82QKR9BZG@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
Cc: <dri-devel@lists.freedesktop.org>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com> <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com> <sashiko-outbox-262133@kernel.org>
In-Reply-To: <sashiko-outbox-262133@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 10, 2026 at 10:59 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/bridge: ite-it66121: missing Fixes trailer on bug-fix commit
> --
>
> commit d093eabd98b017fd0ea0a4aef3c7d8bd5c7c9eab
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
>> drm/bridge: ite-it66121: check for read errors reading IDs
>>
>> it66121_probe() calls regmap_read() four times to read the vendor and
>> device ID registers, without error checking. This leads to silently
>> continuing using invalid ID values when any of the reads fail (which has
>> happened and is being fixed [0]).
>>
>> Adding error checking on all 4 regmap_read()s would be annoying, so swit=
ch
>> to regmap_bulk_read().
>>
>> [0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1=
-02039d66af29@bootlin.com/
>>
>> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> [Severity: Low]
> This fixes the unchecked regmap_read() calls in it66121_probe() that were
> introduced with the driver.  Should this include:
>
>   Fixes: 988156dc2fc9 ("drm: bridge: add it66121 driver")

No, I don't think it should. The fix is in another series [0], as said in
the cover letter, and it has a (correct) Fixes tag.

[0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02=
039d66af29@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
