Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091981;
	b=HBEGytwU3qFBOEPE5DJrJi7WyoeP0LU5EtkPP3CO9Kmfu2dl4IHRW+5rI0OfVcciJIZm
	 JolLpSs4qWtDCqNApsg/bTVudTpUYYq9Y2j2AaqOsy9srlFbRmfX1CJIWpfurWukKVTTU
	 H7JdAqMQrobJJbbPlJUvj0qW+lY0i/9AsFmPOpPwWhTAXrYgv68PPDylovUiofROHt+Kb
	 SSjB4favD3rm7m7iNO7l4oqHP1e0hQgTemnAwnJSWz1iy4m7IraujzbB3l3M3Ri94PTJm
	 wdRb8kVO44t2+X0tO++7r0Yo99MlygBXynHNQ5LosRyUqBQrMIHTaUeP2yhbGBCYREw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
	b=RJXBDl60KSvTJSjs2B1R7mbpvKPwl5Onohvn4YNO6w+nD0TzuEuFH2YUgOCimL/oD5N7
	 lbHGG722tQKTNcTq/Yh7Zbv61HJxvHZm145d6CEky2df9Ka5c47bULx05QW43lvh6AlvZ
	 /NP/ekUMemEUJ1B90RBt2QJXsA1YspHGMnLx9EfgigSEY7JIWKO8bJBXEwIJltc3Iv7L3
	 ZoL/3kzkShvXh+uKk5nJbUdylKeled6sp272YiFzuhB5vd45HAyVdhynHW8jrOvJ4cXSp
	 vYaJuTfscqo64Ji+9EZffETcZDkL/GVrRjEh63SVBhkDHPBds30T0H4+3chb31pOe6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDZz498n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CD2606A320
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 02:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CD2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDZz498n
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso109533861fa.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 18:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796091980; cv=none;
        d=google.com; s=arc-20260327;
        b=AFtIm4BNRPVwkqZKBGSrt7XTKOjh73aWaJvn+27njGmvUe5qzduAsILbZFADVg6/Lt
         S/V/LNeIUY/Yaj219RiOgtfAEoO9NRYKSsBJsH3SMXal9XNgPK2huOMW6hxvLBViltrZ
         e3+sshwu1gYIw6T8f868NVpR+VAoTYbThbfaJ9WJz5XaO3j01YB5qlIdB046HcNMwPtW
         euvEFcOWoznxUmGT3ja01IFy0e209IQjs8gcDKwzVX1l/8otGxy9GGv1jrcRAtP1orno
         q7Ei6fVsGbKSHkqDO0ThQ/gOAKIrYwtHpJu0cYDyj8O6c79FhZ30xHR6G2ijCcPDgD8B
         eGmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        fh=dfvPRi+t5KvUF1qpgNVmacxvd83mvku6fE8K+/2kbH8=;
        b=LTnLO3NZr7+ZXm6LTWXRaU/jwM9drY6KxgYA4qdnkiMYPerPQM3GqQChIFqEBnbAWZ
         tfQcNLB2oEIbJsOCDqllXVY05lmH/QvSXXtzjQsHe8Tjj4TpHe85V05Un2bHL/RDgggD
         ESd4P6e3+pVF+EXZl1ID68qPmpxSH/N3t7mCtlLaDKXt0A5b4Zo6bEbF5r9ZTlVjAipZ
         GZ8zQXQy2L1nwrdweZdXrkt00t0nqvJQ5uy/+ZMgw+BBzhuiWh6nFSIIQ1WKBJi8kQMw
         chs8afuIwGQT0pJaLGjfyHAyM5gVjPbjr/n6fwi8Xv2YrHla5Aibon0jQr3awJyNj7de
         xjpg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091980; x=1796696780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        b=nDZz498nbfFh9oZFg47N4PHx98ZhzC/6+TzkeYQClp7QOkXuuNjp+PmDLnN/WjjvzJ
         Cgq1KWAPBNRRxpXvo8GDV1m/zWcBmX+8C4H7fBsZuAhfnyqTnrT4aSQfDo2BTfC2oIPT
         QvTwNOA2dnjhSaNrmp2bRLXk0eXWd/s+9brQKemrG0B972eVUNzo67b99r1+GygCipeQ
         WnBSszOMdv1jA/4MXcwdHpyUWOW0LCkhITOeFXeLZXhGd/ARTy9/qievHI8yZfvvwp9R
         k0HqvqJxDjgzYaOqXv5kZTctpCeG2e1U07jNJyrJBchMKHsLd+arLn/HsCL62Eps3ZXc
         xZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091980; x=1796696780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spH7DP+fzhCGqaYTk9uQ/85qJwLGgV8ELraPcmb+b/4=;
        b=P7IDX5t3v+igoTH5rkz8bDlJxWHGkE+MTcC7krKjH0BkVKavTr967Cd3CiegRwqb0I
         A+20VMZtB30+nYLp3ivRnSD1dYC8+30ziDrIvJwuWRSAgB1Uc8ym8RAIZ0wyNoN/FeGN
         mCzC6f4/fmfrg/621VG3M0KZ2T/mjTZhRfGrpwyK2JDXwDaqtsVbYa6sF6cyzhLuxcTt
         vJBgK5LlktjujIb9/0WCSjAEXAxzAu1/GupqXiymtDIc+zsYQjdp86pVSUeNJs1rABSF
         App7nZRf6eAaEwaBw4mzpP9GmqkgGYilp4a3c6sckT98GJsHqZYmdl9ntRyfqWdgyRXX
         +cNg==
X-Gm-Message-State: APuU4Z/O57wO/FOycNpQhh45DPROVQIXBxCIf94sG/eEnhMGGH51GPur
	4ONGVxjideo5hcTi0cr+WsAsU9/vpt9hPPJJmaBFHUrjyD3KLO2fvhyFn7oR/AcauO9wigttDdi
	pWn0a+P2ybtKviDWmU2W4z6wogGl/FnQbpHitXNs=
X-Gm-Gg: AZFdTZdaf8KYJ9RUVKlXs3ODr7jkmqeL52kE8+Ux5R0D6g4WO0QHyOpc/K5mg0gTMYa
	vXbt7Se5xYWokz/hIULJas/KPHE5WhMDecfAS/Cy4ZoLRBj2jsKI0WYj23WNZ5LBvnFoTppsEUL
	Ifa+ku0Zu7/KQv9JbThn/o3lmRtrW1Husme8TyPKDRdFu5T0IwAr4a0IFLVZwgKlUyDLVSW6XS0
	JIkOXBoQfvc1JDCtsudWLLMCzzvQ8UA7FLnbsChc214Bk/mm9LR86Tug4K8HG3Gn1wkZ0TOkqk/
	axYAkADEdgjJntygp8v/DG5aYnCy1kDUiP0xBoRdnDmSzXBpmmqdpFlYN2t6g2Vjv8H1qvPFkvU
	fSkI0WujzIEX9wu8eSSn0UAC/nnIbgGSWdjXa52dWM5gxG9rEQJizj/Wb+fwpjZy9XiVOZ6o7wI
	uI0zJTDmAhFFub7Y+fVU3dHGDDdzxRRzSyAnS6DImbwHx4UwCfkKoIMxGu6ObF
X-Received: by 2002:a2e:b8c3:0:b0:3ad:f267:a741 with SMTP id
 38308e7fff4ca-3ae7f8d46d5mr111123981fa.1.1796091979391; Mon, 30 Nov 2026
 18:26:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
 <20261201020704.3545243-4-sanjay.govind9@gmail.com> <sashiko-outbox-242361@kernel.org>
In-Reply-To: <sashiko-outbox-242361@kernel.org>
From: Sanjay Govind <sanjay.govind9@gmail.com>
Date: Tue, 1 Dec 2026 15:26:07 +1300
X-Gm-Features: Aa3M54pl8hORxDZc82TqR_t5KPjRkwA10YlaI2jEsSjtk_f-5MTpUwrtxL0z6rI
Message-ID: <CALQgdA1kLFkwnoqVL3mh9KKcVDJGz+74-HPBcY_xf4Ttw4LC5g@mail.gmail.com>
Subject: Re: [PATCH 2/2] HID: sony: fix battery name clash between RB4 PS5 guitars
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:13=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: Medium]
> Should sony_set_device_id() allocate an ID for all SONY_BATTERY_SUPPORT
> devices instead of only SIXAXIS_CONTROLLER | RB4_GUITAR_PS5?

In practise, navigation and motion controllers either arrive via BT,
where uniq is filled in, or via USB, where their mac addresses are
explicitly read. The probe fails if that request fails, so these
controllers would never actually hit the case of a zeroed mac address.
If it's worth it, I can raise a V2 to make it allocate an ID for those
controllers, but it shouldn't be necessary.
