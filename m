Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798404791;
	b=DoQKX5KP/Q5I2QH3NawzoMvCRuoClKm4dwFtXZfUpUHR2xIQNI86u9m8+5NRFI5byEtl
	 +m2dvRzYNOxf4VhVv84QwJ6tm84gwunO+0YHLyabBzNVJPA9xWr8GqU0NvhNBGA6ncXBy
	 XL09V4gySGXQGOu5WRAKYIJq79ybuBx8h3qvEYfErh1ZpHrl8MQX0nFTCJyCeJ6QmRWyQ
	 bPwbizfowB7Dd3rQ4ozwMhljSBXCPLt3AN2huj8iAp/vmtpD12e4Lr8tV+0YdCPuzGf3n
	 R2akgYlWKnAaFkUtivOKWDijToSoaR+j1h6bPggo0NMSgT+8+xL2cFCfJjU8eIAmNpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
	b=KY43DgjqGHMYbBnmq6nscliDMQGxlmpJYDzLGQLS22J32lDsWd0XZw/1hAITIqLxrtwa
	 yXxq/eII32oSbE9i6BZM2BdNTqfhb3o2+is0xax6/XbEGg7fTDVqpn4uLIHzacfSphHml
	 q+9QhwB4HoxWZ+S5uYDYyNDGIWL+nxh95l1SJ/67UteizJK8AGGRJWEwDdHgnMog7e0eh
	 iQ/NyJ3Hv3rpGMGunvwagZTMmW4AkRSWPH147t5aM8Qs+nUVEKi3Vdoc/x0cNDEoJROTF
	 C66j97yulQTO77uIMVd+9QTPEZDf8xMziWv5SNcKweVLcQu4J5fq8X5U1lP60dcmz5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5g2PZlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799D1606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 20:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5g2PZlw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1163839f8f.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 12:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798404790; cv=none;
        d=google.com; s=arc-20260327;
        b=fQuG/p7zJc0F9IjiekZeFKc+SHTKjUYGBXEZktX4aHAz7BQ+jRTMHTeqKG/hItqfrd
         ix2Mu4giBg7NouiauAcElEf+GYqM1FiGazsSUw8ObNxCMaktLMovClX2U0Yw1HzsHPSS
         Xjoy64ghph0FJbKhq/D3znI7OKsCdVRaV3Rh5Iu7SeTKv0SaCc86ox9mKR6FctqAcVO5
         8K3Duw+eeqEi3GQ8hAu9D9IivQn+3RzVIbL2Ww3QuRWGfZY9+MSzreFOAdcIt2YWiEOc
         VRM8Ahb8nAX5pq7nGy/bQ0k9jgY+yOSlG+NtuweHe5SaNQvURVHlOeTywIWn4svcsLOc
         ofZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
        fh=tQf3f0en9ZB8KhXb8NoCLotfdVr+hy2jN4SeZTjc0oM=;
        b=EsxmOk4HiGs7AYxHwk+WwoBIirTbXEdzDc+4/8I8NyKZbX9xXwh/fnGV5gxsfkZKtM
         pqAl7gY9f/xh8EUFCA7GSJwx/o/x3qakA8zCEuC3bSOHPm6/UzxkXs/3X2HPoeGnvxw6
         L5gpZRkE86KBwA0umcVEnRjWvf3hQ3vsd4eJHOUmX8U696+0V9jQd1eWU/VJ0xq4bSkY
         kPY/HvHktA/giqJLxWCe/hOV4dRlE5tgsFcyIY0TFbwxp1iQy7UXwKiifBDRR3ZrwDJx
         QdCxm4SAId5nZmpEiBanQLGkuEmOAKAB8tjgObVnuKVdmSIRM1bNAkfnrvS4lxkwRv7f
         ITpQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404790; x=1799009590; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
        b=D5g2PZlwPyY9G4tWC+pgRhGmFMcMxSRTAMeXez4UkSd4GCKNMIuJdX8lv5gIxN6vaW
         RuStOQP1dH3STf1JDE+O+HEH00qPrDxF0AKdw15drcaXxd7kl6e5cTzYgX9ktx7aBx8Z
         26KhzOP3J1tKrHXNPYvlZl71LhC3q5nCm0YZxIHUI+rTK0RjOu7QsenqJYZwzpz9BXOc
         hfKHQ5c7X7JOY3kVlT8/g+NjKXeSrdlvCcSNegWfNyeVaI9sqv7/By6mR1c/NWVVpfyh
         qScOSbyisKO4OYYNaCNvHps7e9IHUwTzHBopGrgd1IEE4J3cCZMtxVLNuax9aa2ZJ0lL
         FbFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404790; x=1799009590;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
        b=c1lgk4M+fKzmEOW0WurtKFF00M6ghdKBcKh2LlFCRyti707BbLU3rRqCz9muHCr7Jn
         Pfp5pEg03aNO5b1Tv/EAaPJSs7/sxrw3RK0OVmPYk+axZdz2dx8IfxUHq7byKZrZ3EkI
         iSCt0v4C2SFV16mYys/T7vCeMYAkCd0jyxkVxQaB6LtujN47Apr0uE+Gf/X8u/h5S6Du
         Xa9SGWSSxgbiPGjWTdBSLQAs/L9uzjZJuOa4obvV+PsPe2qhnIeWF6ev1FmjZigUEZVr
         phdLb9N41m2fiBsmEMNpMH/Ok8q3sQQwCpG/dsLTfY5eNySVzz8KYyuvlQLhTiWNWXee
         nU8g==
X-Gm-Message-State: AB4q+uFNEO+M1EaUcUAhZ5cSCuQ3YZbDDwWurXvgHrkBecfyUa1CDlcF
	viM5gAo7pw3PTbJ3/MGpBedpGZr/OgLv7KQMQDjchArzeWQxkHxxPQR4UsQ3/7D8NB6Brj91l3+
	gJtVyHQqPLUqbVS5EW3vVvc33up0lKN9edTENum0=
X-Gm-Gg: AZFdTZcfNNSVpDETIIh/CICONGr6QC0+iGRbbr1GaH9a+UhFWVYzVh/Poa1dMoQP3ik
	FwPc/P9EJMRLIPS+8LG5Fk+qa8eb+s6gvL2TJr1y2SFE3kFfAwNJELKTbGrRWb34d7k36yETNX5
	tIn7mTXSx8oV489uYsXI8quny+PFqP11sztbsdhu24Mi88y/TzgCJNvkYwJ3RVwFtC/Xyae8fzw
	NHCLIq77ab90bcXsRT4TWjAJU0jjV6zdN0AVyP/EInaC/Qh2eMG008MkqeG+oa4ZjT7SCpFtpr3
	LnC0ob7FxEw5SCCe3RtqXWC7oHuMGiWeK9xYEv+7mJCE4589GZjmPSeCu6VLRx2Scv5disywWPV
	luFzfjhFG0B6Ho36dFkn0K8ER4hWIGC7H+GMTGyBO33q85k8JRkTmq2Y95GqSJ/in2hv4VOGhFv
	yLgib1murWRG7D5FB9vL12U14Y5NDD98jM3iUg
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id
 ffacd0b85a97d-4f00af241damr21472643f8f.10.1798404789666; Sun, 27 Dec 2026
 12:53:09 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com> <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
In-Reply-To: <sashiko-outbox-289771@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Sun, 27 Dec 2026 21:52:58 +0100
X-Gm-Features: Aa3M54pCW7ewCpldxNR4hUrvPScxizqC4XrVFnc3a17ecIRffwRNFIpeneSeR-w
Message-ID: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"

> Should AMDGPU_PL_DOORBELL also be removed from the AMDGPU_PTE_SYSTEM check
> immediately below?
>
> With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2 MiB
> doorbell mapping passes AMDGPU_PTE_SYSTEM into amdgpu_gmc_get_vm_pde().
> gmc_v12_1_get_vm_pde() expects invalid PDEs to leave AMDGPU_PTE_SYSTEM
> clear and adds AMDGPU_PTE_SNOOPED, producing AMDGPU_VM_NORETRY_FLAGS_GFX12.

The system bit does stay set, but without the valid bit an access
through the entry still faults. On GFX12.1 the PDE then matches the
no-retry encoding, which only picks the kind of fault, and GFX12.1
always runs with noretry=1 anyway.

> On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-page
> descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into a PDE
> bit that must remain 0.

With the default module parameters those chips use a 10-bit block size
and a 9-bit fragment size, so the doorbell PTE is still written at the
PTB level and never into a PDE.

If you'd rather have the entry look like a cleared one, I can drop
AMDGPU_PL_DOORBELL from the system check as well in a v2.
