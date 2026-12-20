Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757960;
	b=2EfEX4MMuCVxNLAZaEYsnXEbmNRdmG7/7qP1E4wZchacuK2GGRPCggX6ruXrat9qdZwE
	 US/c0TUW1hibsSVFH5l7JyXPviNRy85S7vPmXGyhs5cwUfhybsmHV9KNrAqegnGfnPIWZ
	 AuqCatAEnE7FHbbARvOMuwww3rs00u1x3kZDy55YHW0TBWTzanoXBbFVxPE3oHVYRIc3Q
	 ADA0oAGvlQq2u+N7kRNlMqs43QxxCW2RRiH1x92WS2sSmxQ3RKXXBO6hTjjfuEMdWo+DJ
	 pKijvWhh+eTcbIVPE2W81nxm50VF7mDlGPuJYyhYO1aTsTWtR7Mp2Pk3DDRDaMSQ6hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
	b=ops2d6kE4/W0rKKkqdQjb/fI/kQRkx2FuWOlfApGbfbM+qd/HHDSopA/fJiNwSz+18Mx
	 BjnuVsVHlOhh3Vd3FJbFccCHDVwJrfVmHJ4YQMFDSqZoDVrgDNPFvjpaX7k34gZPzcEnr
	 QqAraQMRICIuxSWsZh0CivlpkHAB9B4W3ldNBeWI44i+eH3XDdFoh104x+FFptgGWB1J2
	 LUJdzHOApuaPHe3tkaZN2g6mu8Q4VXLtLO8b1DfyFru8un1T6O0vCi9/GDl/CkUErn1c5
	 FXjDqJNB051gvGMQsKOqnzbUIH+9Mr3OQ2mcanZsRXps2EoPHjkpfzyr4DFMfWyfIGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6JlFMOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648AA606A32F
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 09:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6JlFMOK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso16828945e9.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 01:12:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757959; cv=none;
        d=google.com; s=arc-20260327;
        b=Tjk5GpkfLbhivnY14Tb5ShIMBbqsTUBNsLs+QHR6UwhKIV2mRJ/aPtQEqrPeIWPrwr
         aqFe0tR7Ni3DzWRuAnZW9Jljn5vUIRZEpC28uSlYES9r0DztSGLIcfNnuFWaVv3haEPG
         /q0qYr+MFYyVQuDruB/8KsDpBBJV48ggn/SmNF9AR2CUdMEtwzzE3mOdB1vkGzCFAWJN
         2HpEBdGySZUBj1pKfuyIVtNM5eEPo8B/alFHdPhMjwdZNbXMUzWNJCTXbhll/07f0eb5
         XlMjFgiT29VJY4L2b97jkPWGH7NxtNEleB4QrcxVYDRuDyesRTOfZWVXrJNtPnXc1Ghx
         A+tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        fh=dfvPRi+t5KvUF1qpgNVmacxvd83mvku6fE8K+/2kbH8=;
        b=F9CEH9ek95SaVrqN2Zhclw6JwFajg1O20+lzFJD+z/TSOqVB2rAUCZHCg7Y5gjGbtr
         tIKK+JA2LpAWK80PyQGwzrE63l+cp6yY6k0W312WiJUrVoUcKlLYgSDqfS6O9cEO/abj
         oQFSRorR/D9enjg36nI631dd8AYoTeKCq1YUvPkAKvm3nHnqpbsyCnX4cViFXDPM3hMY
         XqJURiP/WCxg1I5oFm3AKbao3k986HpHB/45793OVKcJrWBuJGCFfECGKOd50ryl9HnX
         1bTvsDzEFqZtmRcRjZjJInNJRaZlO4G7jxjXWlk1j3tSKamrxMBXUYbbXIXFQpjrbn7c
         NiVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757959; x=1798362759; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        b=u6JlFMOKcx9/7EvMLmoHJqJ6biRj9xNh1SzIVwfIn2EPiZXGaosLcrm6ZTr5WtjKgT
         Tr4ZSQybEgYrFHLszmuNkg1A6f3ZTmfjP5yuHPGcysDn61XS1SdUBGkcd+0fsqpEAxNf
         8WfuGbtUfn8ms0uv4jpre24pVgMU7psABOv4ZweE1UlRnRTmm0s+PQpGM+RHH4nX9dyZ
         M+yggdk5on+sk9P0LaXuaUJwczMWu+tMVcF1CtDlENfdlxEkeVy/JJpYdOJWi2UchyEm
         f6LNQ4jku5pJheQU7T3zhoiciQjaAOP766PZs5T8TU8kM6M5UCtmOBY4w6+ynj2wRbx4
         ccJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757959; x=1798362759;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        b=T9ZB2Anw7DubByGuM4en6HE3zfE4b7cf4D71wpwFr56W0nTeUX59jwb+BMRzUPh4vr
         JKdUKHlNQdCrVtuUjfIsmxUrWAob2SNyQeppdrvAXgqtuuZ5loFesljq/fjutsBXKcdx
         nt+wfaXdXUycT2aD9tX0aKSXVHkV+iGR+I1yaY1S2gkjUCwH7sxGEGSR195F9t8LDJ9E
         9iiFt8Z6MSlEf1K5On4fy61WmnyCpGlsjudpQI13N1jjzDKEyO1ddmiKqmU/CXZA4D7O
         +lhN+POqo1cWqowXb7bc8bGcPsQn3fG92rir1vo0HAaD7xBRqMooQIGkkeWlTvSd3x0x
         P/nw==
X-Gm-Message-State: AB4q+uG58P6p6P4nQS98LCd4jCe4y8C1VyVON1YryCPML+rYHg++tTAx
	E+gVutdBun+4clipjq2XMaud5sEg+drgsHnSQtzrUHxg9hkmnPkKdEAs2Zpe+Ikgk86djnzHB+x
	JSgwMzVVZ1rF1pzW+ATpaCkhcTSaWqMjQ2sqLluo=
X-Gm-Gg: AZFdTZeHHH+aKHSR5pheOwqg8YIWZ1iwIGJbvGucyWv6sNsW6pDpF+Ff1xN4TCkz/AL
	sgHulr8iE6WJ+A35NLS1RqNj5hm4rCKXYnVlbvA/xTnrz6DBfs0uUykYAlypZmRz/iehV1UF3Vw
	7hrqielX+3WvA/XYbBiWeHRBqpVEkxiHSDgG+4ztWiXsjMnW00Gis3WA15jFntYuqckc3MLsuEq
	109aHSIYA19FZUNz964yVkVRuwx9Vrx5tNtmvhdEPXjtiZgNrecqYO+pvJq/xbmXF599uOIiQ9k
	hSoTD27yKNK9ym+5znfSbRZ8YYmnUEr3yHEroAk1zY9lbgxptGpXFb6CHbmEriZVyUXhd0ckctf
	Sm5XYiMkJJE4+lL+MO9k75bVUIZXUyHdpMkrLtn+OFNICkv90cxgbehd28peX
X-Received: by 2002:a05:600c:3509:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdb25860bemr67843595e9.14.1797757958672; Sun, 20 Dec 2026
 01:12:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179775657898.1401462.14078411280509014962@gmail.com> <sashiko-outbox-280192@kernel.org>
In-Reply-To: <sashiko-outbox-280192@kernel.org>
From: Kaixuan Li <kaixuanli0131@gmail.com>
Date: Sun, 20 Dec 2026 17:12:27 +0800
X-Gm-Features: Aa3M54q0-JNpOmZDH0fnc1PyA8hXN2lJOWLRf9tl9DJPZ3QolplF1CDjYKa2dNg
Message-ID: <CAGVefVXHAeg_9hCMs5MfLG4EmbZDW14XJiMAHw=BP-WU6gDKFQ@mail.gmail.com>
Subject: Re: [PATCH v2] HID: asus: check drvdata->input in asus_raw_event()
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"

Thanks, both points are right. I will fix both in v3
by returning from inside each branch.
