Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990022;
	b=XaXlLr+7Aj6djCnFz8iIakUWWYTLNMPOgHOX9+TVqy73bT773BAlrZVzLc3Nm9XuvI5H
	 YiyyEjuBGnmnMZwkaXUwu7iQx6QHviGrmhY97RxtSfAK8iGNroAox3RTpdVhAUYBzjUZb
	 YzbnCWnP8lfxPB5rjIs9n6C66UHYfIB2H0FMJW49SCrNnETyh5x/x/HCfjltdx7e2N1D6
	 qRGqdQRj6tYVUa93mqQDrccOYw7mP/EPnI1JUVu8Ami/AI1GWZyDDwb5htIUJf/5DUQ11
	 jBM3u2JgNM8ND+dKlC+m4PSDcB3Ywtkh6SPu7C4Yl2KzIsOHRQ/xQlb2cXmrKVJAjsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
	b=1e/n7CRokp9PYBUfgOj7vNEk5uXEewE75afvhTXvtJtsSrw3VsZnsHkbz6PL0NyP16Bb
	 smQSJFvDzEwCoyHYpNvvzo++GVLTrnnI46hqLO0HjzypYsbhd6lEduO6jJajPFcZx79vt
	 rhtmyTw+ulKowsU666CPNJvHi6LS0c9aOlpitJ0uYX0vcWluYD652lEKpTegqVU+2DuNb
	 WgPMDxtNeICB2dXd3XcSbBLb4pQ+7SHXw+xpyW/1Vk7S8u8+HR9lFeCP2PbS2KeU86aFE
	 3TPBgcjyiqKZg7UI7/k8f78xUQQrZa41xhDn3Ff5lKeiFVPhghZz432ssNeeOzlH7vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBq2xt0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A21606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 01:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VBq2xt0u
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so18950a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990020; cv=none;
        d=google.com; s=arc-20260327;
        b=s4LfFtltrLkdd5TzLkiZnIckurk9P9zmZTSQo7cNPf+6JaCBtPaBgBkzVFSzDvfYpF
         Y0NssEwR0T9N88WXdY9KwhcJuy0ZrMn68YEfaJc5bzyjJ9+z5l0Xpl/8yVFxhFqQ3bpI
         eHdm/+FexVB7uXOAof+5mpBDogD67abLkLDylSPTle5GYtuD2Y9V1bq0df1z06iKoxAL
         Fmu6caQHhd74sjdhfHi4mWl8wMQzhavhdWICjDLhMV++cqv3xCEq9rw3T3rM3rzOv1Bb
         c0EelXDvYHeJ/PPIFYM9Wj8b5Dg9FrAuyLerEQlZEgPRAc1kpXThnAG0613suRKBecQq
         aCaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=QEfCUF/gLdiPmpTgCCMgkwt2zs+f0bWMQI0HvEXrfu0zkWfyRHjgi/vTm62njCFq8R
         V3KQ/NTkOPJEAD2AbyI1QviKNd3xyZZQGwBU6NemN/TIQBWJuunfUdDUEflhk7SMZNWc
         zOpIOBBJNcBJAFxRT3OLlXsLefhHAOncebERoIhXvQi4/d6jPz3SClKtrmNLcRIW6ocI
         R2omZx/YTZgpc0r1H9HKjAsReYK9TgKSYSNk5z6zN1D/Baltvq7Fl3p1w9B01tcLYiN2
         rJWsOCXrQkiiEtU51X+9//A/D5RDfNf7SivHwPsgu1VNNl68uk2pubNOO6p4Y47//sz0
         QFmw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990020; x=1798594820; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        b=VBq2xt0uxkS8aX5HOwV4M58CWj3h5TemBKX5qv14u4ahi5s/6O7N3ANFpBbadefz+T
         FNjKNMIiCasLmVMKv3XS+agxjlPtp9YFn3w2fW654gDYJkdN7gsNhktlJ7QwMdeIyRdM
         kJKYAJQSfOphLh6MbmUnHbrQu8Ow8a82IW9HFYjUhHEQ4/6F1SCiJ+bDF1dhOYUr7U9e
         MhMgy6Nbnjv6xf5kRBoIyelTHcfpje8jXI/lGnkrnFpIYhylSqOFjeSDnt2QkDsSUQ4F
         rOVBrY799r32flaYSYaPC5UdZMrxutypJPYVINEbb1vXTzDyX6QPOcJgBPQIO0hDLxmy
         Ot+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990020; x=1798594820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zpk4PpY5gPW/AzLQYzFy6ZclzH0zTYW6pnunwjsM8uk=;
        b=qjhwjAY3jXecs0h3x9tpckEyFkqwCtM+2UwbERjbaxT2Ij3xNywdO82XEk+/el5hT0
         tlY7/3z4DP52tKnKEZtKrkhdfGI5MpcZR+TflkSYElkOTWpF0YIt2xpxB8SazJ5hQO7S
         ctir8eyjtqabjRK84dFAJErIa8uN43Lv/C/pkNfDCmDsQWKE074Mfw69PUCQPaNNaZ9v
         1jbYq73LXdqGuNlxJ7Ec2h8OKX9ANSnOWoFstnnAwnqZ+FiQSgYoNMsy/7N9D6ZFGR+t
         uqlcWLP6tuqRF8muKdU2l8bLSJDnNdTdctDETaNvstWnvygf9hcVlMEOy6EDV6k7njQ3
         IgNw==
X-Gm-Message-State: AB4q+uF0y6JjhBKEnnYthJqtHUHwGmyYndBhvX4la5/j9QqoQ34xVgTi
	H1c3ozN/ge/Dl8Uz9O2pZpVPa//fkFGwju6aSiiuzkISReg6jA7aLTHN3tfmKuS0qhvuBVo5WpH
	xRQIF8hX7J2bEahwDSGqO+3+YcfUt6PF8snpM4GKPdDm/XMvgF9WdYZab2fE=
X-Gm-Gg: AZFdTZeKcikFZzLckJsGrx25l1LYIw3LhKnjViCmcVwM37swIqMMmW3gRynw6odTZzu
	n//s3cdOF8/Ma8g32cdsgRX5Nx3st8Eoa77lmn6o/ytdjb9csp7rvl/AOb6xDfqkuWAlzFRdNtQ
	1K82Uf5csfi11Trdp6pA2FLFPs6tDfl1VG+PoT7xaRx/lbFjtnPCK2/tOipuWxS85BUzJq8nWX6
	S7RQHNxJyovZKhAmVozGtMwyG9J9dwuWxf6eTByKHujFVuvVSkuWZmEvnmiaRJV3jvQhtqLS9ql
	gcuPk5/eG/YhyToj8CITGmdOKFXb6/b4y3jyUVP/b9v7BSpYOC2wn1yXpb8pldajOb6bBBHVv2P
	b4sBljlm1b3IhRlRKFSe2kzUsk/To6PmQxBd1q4ZCULKbJ4QclXWXEVk8ow==
X-Received: by 2002:a05:6402:901:b0:6cf:48bb:ca93 with SMTP id
 4fb4d7f45d1cf-6d2910b3b7dmr79322a12.8.1797990019976; Tue, 22 Dec 2026
 17:40:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-9-powenkao@google.com>
 <sashiko-outbox-284299@kernel.org>
In-Reply-To: <sashiko-outbox-284299@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:40:08 +0800
X-Gm-Features: Aa3M54pZLUZowAo5jTKtDxomzhMKYMOsjJUhLZkuu2WiK0jwTPWwQW2wrP2Fuzc
Message-ID: <CA+=0d2aRXj_Fd3eTwh3UF0v5X3yxWk4ken23NiX-RauvQffv0A@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] scsi: ufs: core: Activate suspended devices in PM
 error recovery
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:46:25 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling pm_runtime_set_active(hba->dev) on a suspended HBA leave its
> genpd and host-variant runtime PM state out of sync?

Pre-existing issue (since commit c72e79c0ad2b); this patch does not worsen
it. Before commit eef1d74bf88f, a failed hba->dev runtime resume set
runtime_error and ufshcd_recover_pm_error() already recovered it with
pm_runtime_set_active(hba->dev).
