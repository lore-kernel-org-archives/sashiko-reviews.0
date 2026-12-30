Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798626399;
	b=llz3DBYK8+YFJ+5Lc/OK4My9zqbpfO0Kry/toked9Z6RKPzuMv46jiqlINJ0C1K1hazG
	 6TeKu6RXuIQ8sBYZIR3xaZRS6W7fbI7faoJ68qhX9Ql/ajTYh3V/behcilcdApjTpMxEe
	 A/Qgf8peQQfLgEOn76koYtDFRIrmyG4g3HORMjob/yjiAnOWd1WlDxGH5UO6+7st3N1Nk
	 Db3LnF3tR8eEc3vzZYu4HXQzunItoYjAztZcOxJqUnRPQWFYvcOpvxu9vYh2j1mkxno7z
	 xEfgKqCvFgmYimeuxQ27LppD+ZJvybw/Pr89ECGLdLLN8l80+cW4uCQWyWDkkFMtMrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=7Wv98qmhVRXMpBU5hwl3uPmROKXWcEKi0TA0VuQ4A38=;
	b=dvMZzrpcHCoXRXLkf7yCYtL5Cn7S6odFh9mj146VEhgO9PFf7m4w6P+JuCk8VgVfgxUM
	 rDEXeTgIJdgxjUwHFfrRjZ8JflBLCEC0tvVleqzrDM0m+U+ChTwO08itkbcO4q4yxV7sp
	 miCwp6quWJJRqPHY2HrTKRCAQ1J2sAB0ryQ83OvRfAPnJbg9tiweEiokHC+6XqGcbimD6
	 Wef9rxnksRbU1w8j/eN3EbyPJc1XbIZwCzoylVgYPIDtp8smf1lW0p5u+/P/29GFvoq+i
	 4oNmKwcVSgVEF6F10G2doTYTXeY5a/t8djEDETiDMm7pow2M/rliLa8Z1VfVUlvxO2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trKvU82f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E589606A68C
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E589606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trKvU82f
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c3d6b90f8eso35560251fa.2
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 02:26:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798626397; cv=none;
        d=google.com; s=arc-20260327;
        b=Oy5vZTWdl0n6Ay8/wRAzl/8NDqhMB0fDRiAL5EZpKb87eOSeyzfUo21TmiCUmP4QF5
         BJqBp7Swm0P+/qAUcGyMLk1zyIvzyyb/rM8HZb7wKdomYl6R5IlBhB7SbIFiLQQcXURD
         Joq7LV5QY/SMLrZH8ol18pB8hwGLHTB9ZZoksQu4G/wW0sAF2Fub5oZ5ai6WXE1A2WrE
         ug3COfKFcizlRHvXS/vrR667C1qhEoF8lbUbL6jqrA6BDWS3+UPoOPtV4AbGjDdomz1V
         BVGznUyHUnn9sUdtAY0sm69UlOscagP3eR3FNhSSap9SVlPgNG82r5HFhYNcF6znOxq/
         SfHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=7Wv98qmhVRXMpBU5hwl3uPmROKXWcEKi0TA0VuQ4A38=;
        fh=UuEIBvKRIq7mzKoTdrHfg8oBqEUwLmUXvEdzs9U2/e8=;
        b=H0AKzKB0JoUdXklyNwSApQ2YxNmbV3QKx+AnfdLspyRXJvAcZI8T3hZfr5LFie9WS/
         9GN1zcApAxQ0JDMZ1BcpXSd4HY1hjvasmm8uWcgJBF4ow+3GwbL2JHNtgmBoX/ZHhdSz
         Asl4Bc/Tw8oMcYNloQeQBmwupsgnx4MT7azeTUFrlIFrFmzZjS76wCW5iAHjiqJCe8Gd
         phKM2iJc+6D32QkzWUBlicFQt3G1fYou2qDmvPUBUBbmdKxIhfclV94H1KnpqGtn8cpU
         tPkIAQq8J2OO88KVaoCvGztbEVDMrHN4HpjqeZ8WQkGdDDaT21AMXVs3u8QNNbbNl7i/
         AlJg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798626397; x=1799231197; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Wv98qmhVRXMpBU5hwl3uPmROKXWcEKi0TA0VuQ4A38=;
        b=trKvU82f3M9d6m8qZ3LT6S8ng6ztX2JVzkbfKSMTNh7AJj5Efe+ONXGEWPswnoylVS
         t6UC1gLPDStjxPhDZhWm5l3KjAjJfffFVp5YxGUWW8DJQ4Os1Qn/3D2OP/jqwFqJab2Z
         ts7LIIY4L91mla4QgK+D+kQs2ESmGZfd/iFcW1V45OdadgdyWqfRzhCblav4UcgvkIDN
         hjUsXz6g8rGxELcKCNlHN4isdC4DsaMjFTPLTNDpJCcmLKVS2IPsHydN2/Q0d5kPiax9
         452deerJmAhMHzQCcQl/XpA9/yZOtbZ8Zda5qfLkS1Li1Hn0uvGL4ru1Zh3STIVAXQ7k
         P78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626397; x=1799231197;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Wv98qmhVRXMpBU5hwl3uPmROKXWcEKi0TA0VuQ4A38=;
        b=xJX2DAnFTarwUce3E3d1JIVX4O4WmoZf52mqER3uG7fk011T1BrUFXMqdMSN6Le7mQ
         +Wy8xw1TQIgtGSMg5DAQcpUM7vZyf8OgqNc9NMRTEB5Q5Qf1QED1VZyWwifJAqNbiFN7
         naamEI/i4RQICCP6UhjoiKLzIwX6aitFzCszOHfsrDzjc0ovrOQgCXQuJgSKNZ5yKeZm
         DwDy6/s/Mr+2OZP5JiBcU6bq/TStUBglzwiGYyry45qwB2q4uJpciIeACOGydR/r487Q
         DFWxZ6pPLxtEgaXPI4i/MbaH2bBVI425iDHBmXAHsptyNJ5tyasutzmV/2C0YQstcRoW
         8Adw==
X-Gm-Message-State: AB4q+uFcRfcWby4SIUBXravA3d/DG/Zq+wtGO70kXepA2lE2vXC5h1ea
	IhsSol5SYVDNaMMvGhJ8RCMW9/ui67MJ6ULF7zmhU8D8cMD0Qf0nVlXMLSg1gb/81nt5R3t/ZFr
	+sWjrqA+I9S151qPuMKQOGd0Srq/GmRJ+6FqWG9jU+ZYO
X-Gm-Gg: AZFdTZc/re9rvMzLg4NrLfHUUvZ0Hg27BI8q7OA5swxmAnspR3DB3lj+Z1khrZ/6e4d
	JGLwuzEbqiCoGTdMjSmrBfJEhBAXQPniBSlU78R5KFuC/deSfNIqNs1qZAzJkBZSSKsXZJU6mgx
	zebEvtL1hw20osneRlVfE02lApNVJRSMxLkWjzM64nBT0TPQ684FSu6xXzrrpEOmQo34sN3Mzd1
	pw2KpW/qsFFc+FHstg6tS2MSu+6p7fkBG5eHv5d7HnhRZ8Y2hpXSXZgGqNl3UE0ipG1quvvbTZg
	rH+AWkjs19ruD8hfrDUSzM0vmI69H1JI8fnzEa9Jt6CS+ryiemCLVsuivtPbRZprjo0iH8Pb5FJ
	kxv8jVFjl3Oo2fPaYW7Qw5HW4tSCybmvTHsHRxCzUNaVQG+YTgbB66v95bxYxwPjboMoEKOJtVF
	ngGPYM7cw8sRf6lCG5a52kdxfzGXXFzn5cP0di8alpz9ruLYqD9JkJ1laTylTo0YuxqDtzaJLg6
	ViLhHAJ4w==
X-Received: by 2002:a05:6512:ad5:b0:5c5:dbc5:e89b with SMTP id
 2adb3069b0e04-5c5dbc5ed85mr5263585e87.21.1798626396430; Wed, 30 Dec 2026
 02:26:36 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
 <20261230042634.107495-3-zichun.zhang.dev@gmail.com> <sashiko-outbox-292295@kernel.org>
In-Reply-To: <sashiko-outbox-292295@kernel.org>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Wed, 30 Dec 2026 18:26:26 +0800
X-Gm-Features: Aa3M54rffsk03yDf_7QMy4YmxHPreAku2rASdg8pIqWcMlA7uOTFBFp9TP_I4uY
Message-ID: <CAHp7He5qaLK0r49UhmWNXMZ+4a57cDvmBR7X7VHdg=7tNhJE3Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] iio: imu: Add initial support for Bosch BMI423
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> Should val, chip_id, and error be declared as unsigned int instead of int?

Thanks for catching this. I agree that these should be unsigned int.
I'll make this change if I send a v3.

Best regards,
Zhang Zichun
