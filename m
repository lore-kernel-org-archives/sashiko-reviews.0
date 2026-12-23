Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027532;
	b=JxPtYX2EQuJuCZ5mS6WFDs1i5RNMN36ucTuZp3apdH0ylGNevporugiJGJ4KAyObq2gk
	 iVNe/7Ye+5Pt8Msrrz0sZLdq9PRjo7I2LR3Sm5t3KjaLuH4+roEOZdPcBTjf33Jx9U8Fy
	 HFJsbssQlKksB80o08BSfQP7xtG9VQVcu8MpLu+dvRNHPpoSb7aH9FS6JEPDgqX40DUJn
	 +q71jvEs8JrhbxF43EPhB6LkiLInH7C9dgJmcZgyp7JJMRMaCQwyH0tnSA7jCto6QxKmX
	 NQvqKi8ZFvriLOpBAZvkrpeUoLBMJR4oyaJ5TwicKjIojsVGHITJDS6O55gv08HGmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
	b=p+Vk2NwqqwuE/HiVuZD91qKmfHCFhWHr0t+Co3OTyMyFBxg56sk6FXDy8Ngbx3LCvl4h
	 5B/mezVkxswLKl4nU41I/D0OKvaN95tCKs629MEIguI3gL8lbEpT14ri9nbj5UbwrOGES
	 mB5yz0G3UkwBhsQNEe9HNvty8PxjuVtAQtvw6JhqRV+8tEnZ5C5No/PjcDqPom2zjTYVM
	 0BKCzgA6PFueWloPCfnisnq3E2nMu9gKBrz9www77Q7VTaWdYw7NLEyGndq5VxTNNPmVJ
	 oSh65PgdTfnkRgLV9jmgIOWiS7PcOrZ+TxC5zz50dT7DlEU0vPBbQ3a/ydmnvifrgYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/i2aMG8";
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E432606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 12:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E432606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/i2aMG8
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1b56ef9fef7so89289c88.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 04:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027531; x=1798632331; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
        b=n/i2aMG8oKRZoB79jZ6c3GgwW9xb32O5bn1BCiWKMHnyIsgY+uBcDZXE2ZNKhtUcv+
         Rpdz8rKXOW+jlNSwyvdWb04wuHzHQxmjemKgq5LwX0OQbLMgG4CwLZWbrj8WDegHXea2
         jHq2Gnns96fI7hu0ZENFhXgU9XU7NF9vXzfrUSXA86RfxhAaqswX62LpFl/Fsa0IucUC
         YrndDMO9u9k2khoO+deClBU+Cd0KeQ0QADKlgVdrfNZL8TW/FB8OQvJ2kqa8+vFvkr+W
         wGr2Yr7t+IRLhXFIDJO2MmaUqZsJJwjK8p1kYaEyff6KL9gNnN4FsGmoDMrVbCvBGGvm
         FM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027531; x=1798632331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EVpFw4RzKUWaFCPwcBiiQopoZTIu3OkRT3e5fXxFNpY=;
        b=Nca5GMX5hJ1jio0p07Fv+VbaIC+WNa1rFgOqfhjFXSXkeAy0+wQuomdxYUOm7K4u2r
         bucbJdgHhpzra8cYPkgWsBud2++mcHFJ478i2l4bxm0yCKdZINFDdosd7BblyZt60BGZ
         nKkNXuPKYG8bE6+ulgHO7kwrll1r3GdDsV0amnLt0ofO92TRraYAeYgzy3lPaj48zz3X
         D1ni8AqqdycH5XvxwKP5gq6tPY+CMao+N8NWUwPpRrt9BbIuO5drFP8XTSDGo6xM5QUM
         VrCpMeEdPs27hCm2cebC+IjXI+ISkQD2HZg6fyjRrqTmhjh2zca/zC7ebJA7CtUIYWMM
         0PQg==
X-Gm-Message-State: AB4q+uEPZJH8Qdl84lWzyw+qrz8Vo1BsUjkytmIZaUfdJngg2YTO5LsR
	loIWelY2fs9s+rAiG5W1GdkZWRgZ4li8X93XM+V1fGfqDVDtQRBtdFyQiyrcnck=
X-Gm-Gg: AZFdTZe3WjM+44Dmc+kMth8YVXCxYrD6kChrBkMILDei8gq0zgBKQOjzoRE0iuwMNkE
	Fr1yDKSTv4MlVsR+SbpvBIklHVYFQnDY5MuyB2vMRpDctD2dBCCtIDlL7saaMyP+6bhqduH94oM
	19mmqzJPfDiRHjPhdbHe1BYupTy6OV7cJE4aX7YjkCIsKn3ZOipb+bGoAsBCk6q/OU/pncgfuhs
	dV8b4YwsTnCG+t7GlytAc0ksCx4x3mHoRFc3SBZT06wC7zIVvi/vXM5a6IuuRBlOVwBz7qJgUXQ
	6tsOfLx3Da+56jTFV3wGOPzQrc4eveO+R0RtlKuMAQUlVXclkGZxcZlg712YzdctxAiKFGRXWK1
	cdPzc93pjaS8CneiaeMrPKRdJMmIimz+vMtzYhhxWg+vpzPq9dM0NyzYyuQnExXF4j9SV4MFDK2
	vtLdY9fs2rv2yaUTcXvsau2pEj66sfJEZgm3Drk42se+cF490coPYlBXiHVsPsObbcOPugiCZYh
	rw9jDEdIEjn2foeD5e3BGgfiNFwJtz+i0q3ha61p5ciFZovUEeNS2iIvcY210Yt2FxPOSRROiSW
	nI0D4KMtP9TEBzmxMuLjbuQ46lqOUStk5nIBnU0j3w==
X-Received: by 2002:a05:7022:b14e:20b0:1c4:8fe5:2f1e with SMTP id a92af1059eb24-1c9ba53fb8amr4931703c88.6.1798027531408;
        Wed, 23 Dec 2026 04:05:31 -0800 (PST)
Received: from localhost ([2a09:bac1:3680:40::2a7:62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm31393918c88.2.2026.12.23.04.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:05:31 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 4/4] drm/amd/display: Test plane, EDID and FRL bandwidth error paths
Date: Wed, 23 Dec 2026 17:34:46 +0530
Message-ID: <20261223120459.253432-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-284761@kernel.org>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com> <20261222175049.1212607-5-muralikrishna2444b@gmail.com> <sashiko-outbox-284761@kernel.org>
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

On Tue, Dec 22, 2026 at 06:03:30PM +0000, sashiko-bot@kernel.org wrote:
> Can installing dm_test_colorop_alloc_fail_ops with NULL init callbacks crash
> a concurrent amdgpu device probe?

Yes. I reproduced it by swapping the ops between the allocation and the
init call. v2 will fill in the init callbacks. A probe running at the same
time can still see the forced allocation failure, but the existing colorop
tests inject failures the same way.

> Also, restoring the ops manually instead of using kunit_add_action_or_reset()
> means an abort or timeout inside amdgpu_dm_plane_init() leaves
> amdgpu_dm_colorop_ops pointing at dm_test_colorop_alloc_fail_ops

Right, v2 will use kunit_add_action_or_reset().

Both only affect the test in patch 4. I'll wait for review of the fixes
before sending v2.
