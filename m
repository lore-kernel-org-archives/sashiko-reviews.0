Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605942;
	b=NhEDCY/apjR4V2sCw4TvnPH9BZ9qT8AQ13eZfQd9iTayr/7t3x/D7ShRXPLCzd+Rax1y
	 CF8oJuoBVSqUPwjmat+DP4zsu0WOwZiztv9YRZyGCRIuqbaVzDZ0A+nxRsz3QQN0CUbLy
	 e3n8sQW5T8Q0h8eJ87VKArg8AjeNVJS9kiNvNueL+co7hz8dIFBWWWOZd52O/wzr/g7hG
	 tV2WNXNH/jdF5bOobKKkC1UJ5gYtvZ79uLMoB5wd8yxn/z5mR6IPNK9x/3zL45uQV47ti
	 rgy7M+M4nFUhEV+CyysuR12hZORasb8n7I0KjYdCQuAo3TgqXI88xSJ2qBqXSBW/U9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605942;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:To:Subject:References:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=9E1/qDpUCfeAoZ2MCtmOFFf2FwNWhS+bdcBDr+XlXXM=;
	b=SFC1RIIMrEwKgUO+KQjOqC86WznN/0gc3nyEYwe28Q4RRc1tK4ajb+YmuTIbXJPn8kXy
	 tXV/8IV5AS3FxGdKNgoQCkIaHrololtf2ZyraF1inIAvAWkBfF3dltj5Y+dygTS2/JVZ6
	 9S3nTjgr0BqVGe6cTE7YY7GQo5CwBSw0OlLD2Vk65FVWG/9ysyRPXFggxzk7gJ/nlQzli
	 eTuqY+fX02wHDVa2t6xzfUzFQt3ZH41Qu9qyCfn7OQughwUUndO28Sjd8X2RAqBn2brd9
	 vvZ3lezR6ZhN3cMoi1JNQlD12v3jFuQYGuvI6GcgwKHnkkichTdx5z34u+ZlqPqvrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BmbxL4jR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C47606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C47606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BmbxL4jR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797605940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9E1/qDpUCfeAoZ2MCtmOFFf2FwNWhS+bdcBDr+XlXXM=;
	b=BmbxL4jRXxHH/1RZ7tbymzVIM98RKadAvj9vP+HJFyQ/1/sRGNzX1X0ZU8pPS6w/ce80Ms
	IWqvKtguIlkDBIv3aF4/a7VMQqHPuf/zaoKYcS/V41I0meXXFv89bHGXPkts4JJ5AhYz1C
	I9CrvUGY8fedO1wrcQ0SdX01is5GuJ8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-KYYmFH6JMq6rEqfInuBqtA-1; Fri, 18 Dec 2026 14:58:58 +0000
X-MC-Unique: KYYmFH6JMq6rEqfInuBqtA-1
X-Mimecast-MFC-AGG-ID: KYYmFH6JMq6rEqfInuBqtA_1797605936
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so17258155e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:58:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605935; x=1798210735;
        h=content-transfer-encoding:content-type:in-reply-to:references
         :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9E1/qDpUCfeAoZ2MCtmOFFf2FwNWhS+bdcBDr+XlXXM=;
        b=bZ4hPyg/VdFz73E6hmeE3gZdoyQ9G2IL+3fCVKZ1YtEW40wDbIRzpeajoGNCIy8KWg
         kcVyYI5pfqZqfLhzOTbwDr6FrJShXdADr4aq1KMpEDuqQkEY3a4X8y3AIiMtVJWcmHBd
         IrHHeRTOy7XgdXxTkSit+zhl+vNpTQNEdrUaMuAgCwasWfb19AG9v+U5M+PBUgQ8PR8h
         GTR62DFUqieWasqbpdFSmr9l7uLQhBiYM8yO5L6fw5I0spEvzuRYXbZEFfKPqPWv74AB
         YysniuouyCOozw3RxrZ4y9fs+Ra+GMywvIcBdpSChYzf8RePlvZZzgMQym3nB5fS1Qbu
         NaSA==
X-Gm-Message-State: AB4q+uF44NttwQgQMM6kGSNpbHBRGUe8rnORR6qqX2FKy8L7yPxZdodl
	AwKlKButftLrghYwGcMf/uPrzQbl/FwrhSo310ZxfTz3P2hL9sYx8VybYI3CmWrQocz503PRxei
	nHQBMPt8Ii2vnR/WOZBuZOAeXoBkz/pqPHwtypb33CyEQ9b+KuMWsPl6l9Tf8FrHq650dlf6JUZ
	vgvAd07xhuPY4cnVzKP1QqRbbFsA9CGnAXScFBrQyD7jVbdVF7/dRupQwScpc=
X-Gm-Gg: AZFdTZcZVHzjmLNDVdsqeFoO7mtZ7A7GzNhGMWE8Js7P/uinwtO1IYz3Z9M7Tr34tGW
	e5uyjxXMqR69V5AZXv9i4aNmG+nzSo5ev7KRD5pnvG5vVLkfJruwL8X4i9DJ/YAHSL6JB5rcmrn
	/wlHN7gcTMcwCj8qrPlBy+TSXc0oYPGmZthqWfzVTP9rGZ31z788u0qOG55/AkLfv1qPvofVtOj
	qyQrjz4f+//KzO1WyLUF9mCpAhQXqVlkmCp2Rm1nJ7c7EZtQCzkPRdeEulSybxOG8RUiXnOT1SS
	Go4+hYzKkVagxLgChX7WGoryQv3XQt9PIMpMRkAIv/1Ia8HkFXMfjSzo49fQPhETs/dmPHngim9
	qHzuYhxHbwGmB3rPkVsnq/YdofoJPbypGkaxGVxoRGECN00tdmjJR2YZN9uOOowXccMZvnLDmmS
	3uxQjQ7oP/h47DHBasebiUO+zTRJ+7GFsAjN3LNq66aHVm3FzNYBF28QO5P+buyDbHkQksDSCrb
	ZLjJOR4rGg+l6u0OGfDJDvPglq7x0qtiwAxmI9lihYTN7M2GY8pqV7/STY1x1p1k70=
X-Received: by 2002:a05:600c:1d06:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bd9e0e00bfmr109703695e9.34.1797605935743;
        Fri, 18 Dec 2026 06:58:55 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bd9e0e00bfmr109703335e9.34.1797605935385;
        Fri, 18 Dec 2026 06:58:55 -0800 (PST)
Received: from [192.168.1.100] ([31.221.225.254])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm39530285e9.2.2026.12.18.06.58.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:58:55 -0800 (PST)
Message-ID: <afd7a230-05fc-4ffc-9fc0-c5c0b8f6ca75@redhat.com>
Date: Fri, 18 Dec 2026 15:58:53 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ipedrosa@redhat.com
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
 <sashiko-outbox-277330@kernel.org>
In-Reply-To: <sashiko-outbox-277330@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6OEoqXELCXmKDDCheJCi81nXkp9UAZFxZXtQ_UJWlrg_1797605936
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18/12/26 11:33, sashiko-bot@kernel.org wrote:
> When exp_hw_support is enabled, pvr_request_firmware() requests
> powervr/rogue_36.29.52.182_v1.fw via pvr_build_firmware_filename(). Every
> other BVNC listed in pvr_gpu_support_level() has a matching
> MODULE_FIRMWARE() entry in pvr_drv.c.
> 
> Without it, modinfo omits the firmware path, so initramfs generators will
> not bundle the blob and probing from an initramfs fails in
> pvr_request_firmware() with -ENOENT.

You're absolutely right, I've added the missing MODULE_FIRMWARE declaration for the BXE-2-32 GPU (36.29.52.182) to pvr_drv.c. The updated patch now includes:

MODULE_FIRMWARE("powervr/rogue_36.29.52.182_v1.fw");

I'll include this in the next revision of the patch series.
