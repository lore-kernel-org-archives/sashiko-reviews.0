Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913904;
	b=2sTBAan84uvvHPxoY79uGWmCNPlON5gJrVrmlAOWjuPPVz5YGfyOESr4RHb8FtmvsM3Y
	 gw8rxdwVPTF8q3WYJWTmALOyhXNXFtNP7ZwVCqB8EcCgCCdVsQgksp1Eoe7CVXsYV227c
	 Sbk/kleP1caEfON8uhrfN52TFaEAALXi9UrseKHYLIe1ybQzLW8fwkaPXMn50T53xCrcE
	 MI7zOrFqbllsMIzBBvZQHnmvYO7L9N0AXyx3kHTC+Ala3ssF87M09jl4MmpvxkVNwb6qu
	 rpHGRCZaXEKl82QnGz37el2rcWRfkUSeS/BEytdCHl+OkI/OQJ8R9pu0QovQPFupB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
	b=4GF3QVPF/oXzVhtntZhZRz/eFFJ4+7hj0x5VG8Jq3Gulo+Mar2EVQu2jO0yvRuBFaprc
	 gTkcMfHh9VbMMrxrqPM9cw4ZO4nUjKKSDC+kd+FAv+LfDvlIeFnGsgFlXlWorPjcIJd3E
	 dTn7rYJkrvQ4Zf5JFue4qs2kKVjkVI3F/5tNCc7lkPtz3FIPO2qD988wYO8i3/wAjW1rR
	 juOZ7q7bqWahTY5uXa1yI6JMrd4JTQU45eJMkSKDh0vTq+eI50wh2WIIMJcwwkVSHr1vq
	 xOUtUNi2ruVBhzcZZMXtQmxqjHcezUNJCN+00TmLDgcFsNhStu74ZaQog1M/eH6nutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UroUPBPa;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF032606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF032606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UroUPBPa
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1313562f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913902; x=1797518702; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=UroUPBPaj9kdt7qqag6T/bdR6qStDIoSCYqoQjMBvBzSLONwXv8vqhv/kY994+QZgT
         HX9x9LMVzhMnePXkXW/b2q7CyD2cmXCZIFaZ+66Ww/43+YENVdtDeXs6pUiKGpA6+2YW
         +gObaJTuV19MlLc0jd+iR4sfoH9Q5Zih9B+aX+Wdw0Ua+n/Gh4LGBBNSZB2aaCqCezzA
         PjYJFd4l+1nl/gAdmEoLG+rQTNX37ctgr6Qp0FA/RrOb0PL61DAcmz3KWPuVk+/iFTWX
         qLShCEZyEzz55035YGFu+kK2DyYCN9qAKNhNVfYhUpG2qatpEefEKA4YcXthy0kpWISf
         GVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913902; x=1797518702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=qcuDaWBpwiiLjmb8TtHmGu8fqGNu8wcN9jGnjvWAXWuTShdA6ulV+zqeqkFXOycw4U
         gjqz5pFAhUoTpuSHSe4LaqCWyxb0vVbEN3UaQv3YpR3KbL9FPY15GMzJ51y1oarUCXtV
         AETHAKizphMydo+J6DRU/Vn69fMSyRHX3h3AO1VVsdLuaziBH6ZTpiA2MaFlLSmTXaj4
         kKQM+M1hweLq5LlXCWx2asWrkeS3iGmDBbhAiVUS0fwA+RYG211vD5IsohQXvSUoj5Oq
         iJGQ9IBVk51HVmMFpQMu434zPFuR3rrt6SCG3/NkjFVPh1jhSCk6qK+C5aezCmw99QVE
         7AqQ==
X-Gm-Message-State: AB4q+uF0O7osrbrhc9OB6ApHcXwbh8mijs0hK2ODefe3sz9IyNQPQjVC
	th04GLWy2PVPhFnwiymoTAkdC6kHboBwGYoT/Tm9DjZPSbmgvz/4FGOByaiNjw==
X-Gm-Gg: AZFdTZcYBnrKcI8TjfIJ56U6QQZFpKGnlvuu0tc80Tqai5uYdgGAlp563ixImdkaSQI
	u1yxm0Wf14kLwFuFPd+PrNdHYJHuKUULy3/qZtMb/CZXbxlyYzlHXGNhDZiSZ/tOMGuLZlRQPLK
	JtR3jJu1XctG5XZ/4eSz4RmGAB6BSFY/d12vpoWU3iWUqk4UOoEGJLqn7z/85mROOIW0oUe/Vsf
	i2J3hgcVjNofiyQSrs/ruzoIfW49oJhMqNZl2Ma1+DuanM7MlOzae+tcBcXAcTA/IZu1D51RJTa
	zi8aG+eglh7O9gqyreZUmhDF5Mt8pWPuBbtlEGRyNAWlk6NsQ1G3Z/yAYXdGNpfCWwuCdWDgdPF
	7j5Brut3olfvypmUfpfajVQRyxqnf+KJ2PQ7irXJdTwk+nHQvhOFnIUTTVsoguvgniVuY6vipUt
	RcyRYh+mGQHwvCN38IU/BCeae6zid+/vGwAuscRj+nDH7DuoEMrRfNvrEFDqyUGUADLpfXyPJ3Q
	aTJqCVq8ABZfLfYr4GzS9MgGTk8VsBulf/V1oRhDxnrt0yMd2CMuYwIP6Oe60FkUjoKmhJ44HS9
	g7jBWUWddnwPa01nm3ebF3mErsc3fv1znawrr5YGc0l/spbBSzDOFLqWNwUEeoLd
X-Received: by 2002:a05:6000:238a:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e046db9c8fmr12638774f8f.13.1796913902252;
        Thu, 10 Dec 2026 06:45:02 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm14148046f8f.10.2026.12.10.06.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:45:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Date: Thu, 10 Dec 2026 14:44:37 +0000
Message-ID: <20261210144437.3847304-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261318@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com> <sashiko-outbox-261318@kernel.org>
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

On Thu, Dec 10, 2026 at 02:37:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
>   compatible

The binding is already applied and in thermal/linux-next:
https://git.kernel.org/thermal/c/07e4cb69582e

Stanislav
