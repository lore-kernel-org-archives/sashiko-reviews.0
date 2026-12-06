Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542891;
	b=qL7o1YWwSYofJsLE0faOOCCux3kTvSuLh0ERaxEEtlJnOEB1+jQK4eoTyJbzzQNesSXo
	 +djK06rV+halKZJhNJIwBmcDgCzTEgBqMmOuQX0A92yQFj8k0jiDE4oBt3xNAlv7c7tpR
	 ICEVkMa6F1C2fgyCU7ceDZbsor0QVRPe82pdsDBytc4MSe6mTkqNVGeYVN0xe2Mt1P3gP
	 DxJKvOB1dHrZeSI9CHBcXbnG50oGsbitpOb5qS73WbntqprVdvX10HXnlcJQ/V9iffY3W
	 dmEuW7OSBIRq8coM0X//vENHuCGPTfCJmXne1SjpJ5pHY3YlrnxJTiKJTUdyF5Mi1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
	b=tbk4c9zI9IpapCzB1aU9ttlXBM9R6zpdRIkr1GKukOnyY8zjMfNt2j2I1cC3f/8pXbCE
	 Wgqx76ZDzuRKLbpFHQA+JyO4H90AEz/802luM0dZvDK1gBGQQJ1eqqZPYFh6CG4Ni1bfl
	 Mir9sjwKwCUigQO66q3LK4IrTGgrvHG20bEcGEk1X9sDraSK/kj3I9WvSvJ4xRd9JJFL5
	 OrotFpaIOLM9m0r7hP6cYbKUxt29lKuAxjSkRO9kI7X6pl/ximUBm/NqGQgBcEY31J/x5
	 XLuMQ1ix/oGYeea3O1xqES0c58KAbAkCxkQt2emIahXE++Ox05Pg0lZYdXVhOpz4BEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgIbBttd;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775F0606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun,  6 Dec 2026 07:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgIbBttd
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so55376b3a.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 23:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796542891; x=1797147691; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=IgIbBttdrZErkz5ejzErZEA44XZYTNFKZuzo3+P9c1D9oTiOtGjtM/7vEUjXTLLvwF
         VhmdqGfiNjU8Z/3ec5XuipTpbhVLrbx4g3B953N+EyWagaYysbFQdcXnUtAusci80+6b
         gkpJPLbzw0yqyL1Vr1btQtyKYx18uD6r3JxfpEB1RZmIk7To3bAVJleau0MU7UCkeO6d
         +lw4bni/73DFYwA1cMY6ezvAKCWB04BMkH5lI2r8SCucUqlJgTXOKGl/D7J0bGUoRbWF
         pvVtiTkPzr+ZHvOi9p5gezZp7xyy00+KaWILwSXTyxJDNZRG+h9Y+PYTA83rPmexsJc5
         IlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796542891; x=1797147691;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03G7QCLLnm4HIgh0Dg+n45CatCpPhdE+m1YOEhYLesg=;
        b=AEGeJ6peK75Dmn7uQRWlOLCxAd6WQjz2QRRKf1xCXCCZXXGKYihu0DJ67wPaJI/Ii+
         iqbs1CPKVJ+O9vLmgTrUOsHcsgfi8colcs+CKupI+4F7bdSTaSpYRf3zLa/BLiSjto/U
         fNwgCje6uW4AkZ3MuY37XkarcBVHD2SU92fVvoBUG/kvZuNTSQd6cGQnI21ZjqUs1uyy
         7jHHHI484FL5/+uZLSuID8FrWytt9/We6Wj6vETZAIt9yi0/kzAHlf186Fp8gw9R5qiO
         ndu8Qy0Z/2ppEkIv9/RtYozZBVNPigi2i2JTxVK90Edzq2Na4+SApC5mLm26pMMgK7GK
         BZFA==
X-Gm-Message-State: APuU4Z9v3CAz4bIfDBm0xVeY4Ffny3XPH0Fz6teIfWazNSSDTXzYhdR6
	J99ZolzLYcSeKpoSJi0fKp5jCf/BHPwC7ZgmnQaaHKk5aMU8k/zQlHx3YjEMCoi38ucZJB/z
X-Gm-Gg: AZFdTZeigp37urYGuzbY3Rp5NcXeQZoFu+wUrTuuo9hCwQAFVQXGZu1IuOd+QcHAC9M
	c7ZQhM5zTm9HeODxCr+D/OjtkgjVPQSmz7WYQBhmkLydCNQcWk7AL5KKPfJGlJT87nJFd4badoK
	M4vjT5lYtfyzmMBw5WQjvYcknhwxUY2BBYjbhl1molm2mWhKn7U8FqWgq0unSsIEaaGzXIbBkUd
	5rEs8cl2gri1xb3O8WvsExUtaZqKIi3QuIKgOzMXgaDkElXtjXll+IiUxQFte3Gmt9BBedYJUDv
	nJgEqd5a2grOsjNmlP4Xxni0On4v5xxBXDUUvnZyKmcDDMZ4XMuoupcFbGAzIjyxYr4S/9T/5lB
	iQsxMdgmOnt6+ruTBUU38/fEWllBjVeD2NNAltI0CgEsecXotWiKKv4J14prmeoFHWhOCKtGzUy
	4qZBuH1V2KWowK3SHGP7RVeK3qgceM7oPQ8Oi1zIsyuKMp32ikYdvfwQmrfrGOr6MnEqmIXBCRW
	LnbLGA6UkNg0NVNEAHZXdiqG9/R6+n1VkIa2KKpfZdOSmYjeZATexKOwRf504AvzX+LxV4SuzH/
	VnFK7YvxeNoc7ejIn4I6pCLF0loWy6YqmkEsb6PQTYi8p9Vkx1/aJQXL9UGWMguUNUZHVD/ZkGk
	7b3zANZkrqLoCtQamTvsNOqnw/YGV5fURPfwnxAQ2kEXCSvuiJL8JDdCE0Mnxww1F8hNSnUEIVk
	qISpMw2fQVmtG83eXKY5zJ4C2dOjltO6pV4lYBtzQZmFYaTuwAsds19LpTBlIm43ovBy/rzMu59
	gz4HSbMk/bnAXLF3cjVdysEQqslzZdGwfngPs71jXifpn4J0yDVZ78=
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8de2dd004e9mr6221863b3a.39.1796542890530;
        Sat, 05 Dec 2026 23:41:30 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13a72732sm4294761b3a.57.2026.12.05.23.41.27
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:41:28 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 3/3] RDMA/iwpm: keep the port-mapper request data inside the request
Date: Sun,  6 Dec 2026 18:11:12 +1030
Message-Id: <20261206074112.1701-1-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <sashiko-outbox-252235@kernel.org>
References: <20261206065723.147-1-danjwade95@gmail.com> <20261206065723.147-4-danjwade95@gmail.com> <sashiko-outbox-252235@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 07:10:45AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] RDMA/iwpm: data race on nlmsg_request->data.sa during
>   post-wait copy-out
> - [Medium] RDMA/iwpm: nlmsg_request published before nlmsg_request->data
>   is initialized
> - [Low] RDMA/iwpm: whole-struct copy reads uninitialized stack fields
>   from pm_msg

The clanker strikes again. All three look valid, will fix in v3 once
others have had a chance to review.
