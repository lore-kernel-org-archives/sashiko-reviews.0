Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463675;
	b=MzC7Q4+jbm/o3I/KIc6ds9B0cg1OYSLeil4Fv+rOvDpoUZltuxXIZObxAtvxLK0XkZae
	 6YbRAIbd5IhfkU9oCjmEEMWubsM5ebyqFj2IiRuXJil1qjZ+8Ba45ovamZIwZOnKi3Gfm
	 zbTaa2pdQbmIog1dxyccOHXI/lTo56yEaJdvXruyIGR67Rz4E9k6kLve6Lte8Dfa3rEk4
	 XskEIkKLwyLnswlojH2CqahvdSOBJIKr5nRA45RyYSsrFS530uIm4ga4hjkdPzm/UtEII
	 GMuI+w0GkFOoKjEVbhhjooqZhFbOi9hwgofs/CNJZRdl0AtdbQ9lKSUAZvE6mtK04/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
	b=ptyRHj8QwbP4IFYRCl/0I3ODIPNhOtsFvXCEC30FsW5gTtorCBz+Rgwvnt16ldwIcS94
	 x12pBMwgH5W1zgQJxna8cr1aj94Ns2wS6DoGKlKDQthPhg8f+kKNp+r88cjFTglADNFat
	 T9kdg4wyt/8ErG9/eUnol0e7cHHCpPiauX9V5Su40sHzJDHClutugFnsE9bWrR0j97gTx
	 cgSFhWRCaiL4KSKwmlomlGcay/MziBMLqK+4FNuTGzL0+mV7LA1vnP6Se2x4+NDh1/Kth
	 dQEYb0bp47byqUoPuhaXRpLlePpXdMI2uMu5XHruDGJpfEvLTa8YQWqp4AyFQqzL7JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMEfOFcm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7DD606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 23:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7DD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMEfOFcm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1692755e9.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463673; x=1798068473; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
        b=uMEfOFcmJIAvooBzuT5BG3ToT8TF2ISIU1VVXWGTzV4ofLJDtjaTGivi6KzCFpud18
         MDadSiUnvliRArEv11AaqcZ8RY+pSQm2MqjUc0AqWp0aWzKSTetOsS0QhOwOU/nAFQrX
         FOJC9y1W0x9DekRDk6kVb+A7GMfqiHXO6EZp3vz4zKMsyEtYYu//f5+WAx1BUPkcEyDA
         n1DE9EEHjvzd3gIXOceryHSlKLSkq/3GJXy900wRWah48FbrKIL3jQ+wlZauGwwFyfxS
         S6AhblbQriQN5JFBWcNZUvaqUhyA/QTZAjRdWEMUhFybsk8FUQnlCsPy+tjSYkFZbIDy
         Q/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463673; x=1798068473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
        b=gW+uOPco6stoYY9MYPSCylsWHauBlzs0YnoH2rSSBJDfIfnRPzcI770zngMQY6Ru29
         QuKTsOUucDxAwxSY37etHSbkHZSInY7DLzjV5QOZNbby4nwdyxJNxBf4qcrutECSyiYZ
         9rmrgNQr82oasDXUa1kdmWCIGC/4801x4nmPK1HjzagVOBTwuYE3iCJy/2U9T7yE2NG0
         XxiU3WMFJXnfoy/2RHwZlXuGd75CHH6aQ+gw5mrr9GSkZ0NGVqMGDWY0fOizjuw7V/Z7
         jxb+R0AER0vuvj8Tvi5hUft3nJfEJV9T6HrOpK8b1uJshdKCpvwKFyGMfj797m1mnr2Q
         or7w==
X-Forwarded-Encrypted: i=1; AL+hErGi0bYCIMdsbgyKV1HF/6vP4P38avVWQ2od7kz8nbEXf/zFHSit1wZFJqnBXGjkUtc3bVYsPOQq1VX9BXiLmG4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHkicX3Q2LJGsAE5jiLWNL8ufUq85MSTs9QAXjjDOy6HL4cqV/3
	C2YCDu2D7oQMA4p60DbbNb5PzWqowB2bXxlXioZMRmtIyPMCs5RSEe8z
X-Gm-Gg: AZFdTZfVApHNgAIao3VjoAL/LJFqATEMcqSJmI6G/kmKI1C9YVbZiXzgSNX8IvC1YtD
	6EdB6ZftxVCGqiAlcD8eJUVbAWAEVA2lPQFecBYO+KrDkqCeG4oFcKyB1yrx68j3fxoHxSGTOT1
	ZiOCMbKJXoV1mscG2b39cULqN+LVBSq4N7DvlKaOYOzql5UMZ0sBiaahd9RpHYPuituMSNxk3L1
	tmyDLGCcLEtgNDTQ/zTLnjCOA35ZkfXI6cN61JmTtcP3keiA/wyp0SscTSkXLfSsC2wDBNoNlJP
	Q1+o1Seh3SQAjkc5mfwZHG7A/6DAWcuVGdVTu7SCceIrRNrCDYsN3FYpUHTztvrK005mGLUjiUV
	nrElAK/mgoKfbtN/plmemcE/cxQiDTdjE9qXNfXRorFKdNvFfWBNujIpr85xSiCThsKFf31oHWb
	0QxBG35I9wtfHx8C4R4nWWavF3YHR/p68TD+SD/KTFxlzERsFgWxdf1LKOXmt85vlF225sUUMm0
	TVwKuOLbdk0z5i8f+loVqNl9M0+/9pTWSEL9oKuuUtIXteu1ErCGyssRNnecTmSPTMplhImqroG
	lxZ4krjxxRnfCzFOAqTcr03zISG8KxVYBeag7Dq//wcpYo6uQPhiHJtnUMFIO3k92jc9HJ+i8uH
	SpNgDUBDus3BO5wxNzotMSdXWAG4hfs0=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr127845e9.22.1797463672793;
        Wed, 16 Dec 2026 15:27:52 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm8464629f8f.58.2026.12.16.15.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:27:52 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: killallthehumans@gmail.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] hwmon: (nct6683) Register pwm attributes through the hwmon core
Date: Wed, 16 Dec 2026 23:27:51 +0000
Message-ID: <20261216232751.24497-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <48094146-51f8-48e5-98eb-8dfcfd687058@roeck-us.net>
References: <48094146-51f8-48e5-98eb-8dfcfd687058@roeck-us.net>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/16/26 14:36, Guenter Roeck wrote:
> On 12/16/26 12:42, sashiko-bot@kernel.org wrote:
>> - [Low] hwmon: nct6687dr_auto_channels_temp_read() sign-extends bit 31
>>    on 32-bit
>
> No quick idea how to fix this. Maybe restrict NCT6683_NUM_REG_MON
> to 31 on 32-bit platforms ? It is a bit hacky, but I'd be ok what that.

In practice bit 31 can't be set: temperatures and voltages share the
32 monitoring registers, and the boards with fan curves all report
voltages, so temp_num is at most 31 there.

To make that explicit without changing NCT6683_NUM_REG_MON, I'd limit
the loop in nct6687dr_auto_channels_temp_read() to
min(temp_num, BITS_PER_LONG - 1), so a source selecting a higher channel
is left in src and the read fails with -ENODATA, like other sources
which cannot be mapped. Would that be ok?

I'll also gate the remaining template group on have_curve, as suggested
by the second comment in the review, also in v2.

Thanks,
Darren
