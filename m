Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990996;
	b=4EkGeI6EWxko5rhXBOfqW3oDwSvWQ/zkmWh3CFFJU37KvCUMjy2DsvkM7wlQKZtKZdH1
	 fLYgk9JYFA4FN4lDXJ6vtqTP5RSkj7WLU2cLK8Mxv1erYuRFDMa9cD89Tn+4CKALYng0I
	 UjrEsU4fkp2GTjOZeEKffW3NgDD6KETeEBija/Jga6nGhsb16JCH2hoJVvG+F3Ov2v8qx
	 JznrEbr0Vz5KnMyHPf25pxXfXKsEjQW5Wog7G7zgKyfUjZeJwKE5LL4/5NhYYH7eaKXvx
	 lHVPthQyHqbMvTKCcLkeqS+4Ui7k9hx7P8j5d3MHLjF1wuCZcR5du9L1ytKZ0zDmUIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
	b=sIkgQRaVe/DpbsSJuuQrKW+Unu07GJOTh0bElvyMrYZ9kfSfkMOPXlAyx+zQvavvQoRG
	 WTfkct5bcTxWctFFoNQ0+95DFDT+u252jImP7VB7kvuKFQqIxVwKWdwMJwF3jJIHMEbMp
	 eWtF1Pz1TshfZIazm2viKVS8BsvI9sPHN2OMKwLETts/x+13tEEIA2zw7nn+2Iw5mxzFi
	 lpVj/bMK646mDy0qIPLNaZVmdB/F13VzeG9JYZB98Mpd8l3WYybY88Pqq5exYjWcmAjXH
	 GHLK6khi7KLy4EM5AhppGI12yd2AEZsws86DmJ+Q7vMn37QWQxEdwXwuf3QkrCBQ8CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VlRTUdD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DB5606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 01:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DB5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VlRTUdD4
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so22382a12.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990995; cv=none;
        d=google.com; s=arc-20260327;
        b=ozzsYMO8p8GCiKBL22B++C9tz0cpEM1P94wfXiW/f+WFrSC3RS2dbVUp+WC5ounPMz
         4JlWMaSiF4fQ2nBachbuQiHDgbwE6dkyg5jO9yhwS+SYbLT/aTUhCq69cV4iY0SS532R
         1ClsXYLzm7NAJnwowWJbe18o4k7o162j6VZ8fk4g6rm/hZUe1mwMHAlLw7RRg5/BMBOL
         IkvxdAcLO2CTEF0DQ0efYMweUws4BGV95F/PkqQQ+L2Ja3ozyouG0vQOAZBUcgKHpcd9
         0YZRHFdSKywxDWx4zT0MUx+1raAgVaCFPKeQ1QY72QsPPfmcrh6FKmxQAm2OUhM/hF4I
         +2fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=ItZ1W7pujm3HVfJMEPJ5Y/0xm5vZVtzKLJl210y3+RGbTTRJJcV9ECalCbf8UiNWV8
         ZfmB6Y33/btbCTCQd+unag9FCTcCofJbYhU27jjVFZD4UfwPJtLnryg2ecJsagRINEEd
         C8gb/21E8L/GOCInZybhBSgX186oteJls4D+sPztD41cvzRXenZivSLF6wddH6o2WHDE
         JN2kqwkhYTBWkNcPgLQZq72frDmzHBO+4+5cy0w0FVOBeEkhSi5wLydCelyf1c9q7GaR
         QT2pbRMZru5CC+/TwmPoiBMs9coopTISFbygMbNey7KI0oQ7TL1jnFmSQSp0ZdGUh6UL
         bXBg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990995; x=1798595795; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        b=VlRTUdD4OPoRwhHFkuzzdZEHy/0oUfdEip5XKL8oqRvZrvtLQaj1vct7mKBaKHYBYw
         Uv3ThbPDREcVrg1dUkw5UO9yAYw/6Fb+Rtspa8u/qow18+N9lqldIE44zsvlNXF7sGHg
         mJZshlcERvVk7Lc0YyK8BK4OG2olr7bjTy6TZp48trvw05+TQ5C2ix9ISCuuiSkHeqAO
         eYk9vhuqFS1zJP1VGGFP2EO/mOJQqM57uTfcOvBQLfun9BPNnOMe5QcE9bIygT9a4suX
         HisSKbH/NkR3+9gQwk/EQ1OsFUQbAvdqr5gA8iajI5qYlLH/dXuDZbpGRMA8KgXWZiEx
         TfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990995; x=1798595795;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        b=D8rtXjzhJlxkKmsGBbQfikjak72qaqr8uS6g//iQzB/BOAdOJoYVkq0mXUx1AGRuAz
         zSLisIRx71jaD1dEDGm/tcewShFZYi2pFg8gNUp/CGh1KfY3sjUL2k26zofHR/e3zU/j
         1FYUlZg1z1lv89DwNgR+Lr4l0gTsS2YJLflqxp5604Ir6/rZZLeOb/nfd4xXWD9eF70l
         QAdMfKZUn+cXX0J7aWC1tSwSr7fL66N286TkOZTqB+dSl0rMRTHpbD1KCQT8mzFY3tBV
         cSnPWfvNyKYxgkksc27QF1a59lmoQnKbtXS90v6WSO2jNEcyJicj57OCJODPqXycnrq3
         ev8g==
X-Gm-Message-State: AB4q+uHXY02Wd5LXMLG59//iwE61n1S0njrBR7C3dNAvyOoGYdNZrP8O
	Qr48VJtJaAybl/yosYTZLIuAQew+/44yptN9CYHbtOFWug4WZZgLpGlokBXs56FQOc9Y9hWYUMJ
	4PECGqtDVuD2uMM71NdGjvki5hMt7466Qy/43eEvc4icBDjV2qeEUB2umw0o=
X-Gm-Gg: AZFdTZcg0rhUJVf1keskvb4RBuQ5Z5p5mdUcQzWnmn9l04KaFxqeZlnMoDbZ4Zej/Fi
	Sdk1zjxIWqmE9b+aID1pqCQ2NOG9U9bW4l52oqQxuUSjRqkI4pPiDkIJFL3Rb6KC27KiAv/HMm3
	ykmIXhkeb3Yc/ifQxjn5UfkWqBvZ+tK8mCUKK9YeazKJ76psYzUtUxMyWDjfA0M/PSjPcShgn2C
	AWUnZGnhTul4Efy3jUaTGunmE10oqB4p0z0FHqbPq/6aASMkS3GCG1jTbFnIII67tMztACwarbS
	yIaSWOd0aZXYCfk2tpU25DZlgLh4gO9qj0wHdajcZhDF2DyCdvGvF6cZEhwqf1Ju9CzlxYns/0h
	z3tIWzIwhW+ilVmKio1qTa8bX/rnTIqnvZu0kEJ8delCnNaxJF2hMRNOmP96hYSy2tFA/R1kClM
	XncUg=
X-Received: by 2002:a05:6402:a393:b0:6d1:8a59:ba57 with SMTP id
 4fb4d7f45d1cf-6d2b2e31bb4mr81026a12.17.1797990994497; Tue, 22 Dec 2026
 17:56:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-3-powenkao@google.com>
 <sashiko-outbox-284266@kernel.org>
In-Reply-To: <sashiko-outbox-284266@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:56:23 +0800
X-Gm-Features: Aa3M54qI9C3DX4rFAgGNI2k6o2HAfR-yGQR8ElIa8h5i8FgiU7xZBJ3LS-R80j4
Message-ID: <CA+=0d2aSd4p6p4BHu17W=ZpXXS9+Wp1jOSf+U5fV+fOHat0zEQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] scsi: ufs: core: Skip MCQ CQ polling in EH when
 HBA is disabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:35:05 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Is checking ufshcd_is_hba_active(hba) sufficient to prevent polling
> disabled MCQ completion queues?
> [...]
> Checking hardware MCQ or CQ enablement (such as REG_UFS_MEM_CFG
> MCQ_MODE_SELECT or REG_CQATTR QUEUE_EN), or tracking operational queue
> state across reset and ufshcd_mcq_make_queues_operational(), would cover
> both HCE == 0 and this post-reset window.

Pre-existing issue; this patch does not worsen it. This patch fixes the
HCE == 0 case after link-off suspend; when ufshcd_link_startup() fails
with HCE == 1, fatal EH runs ufshcd_reset_and_restore() immediately
afterward.
