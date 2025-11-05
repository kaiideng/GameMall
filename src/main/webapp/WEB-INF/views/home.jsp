<%--
  Created by IntelliJ IDEA.
  User: 开灯
  Date: 2025/6/17
  Time: 13:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>广西家乡介绍</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#165DFF',
                        secondary: '#FF7D00',
                        accent: '#00B42A',
                        dark: '#1D2129',
                        light: '#F2F3F5'
                    },
                    fontFamily: {
                        inter: ['Inter', 'system-ui', 'sans-serif'],
                    },
                }
            }
        }
    </script>
</head>
<body>
<!-- 导航栏 -->
<header id="navbar" class="fixed w-full top-0 z-50 transition-all duration-300 bg-white/90 backdrop-blur-md shadow-sm">
    <div class="container mx-auto px-4 py-3 flex items-center justify-between">
        <a href="#" class="flex items-center space-x-2">
            <i class="fa fa-map-marker text-primary text-2xl"></i>
            <span class="text-xl font-bold text-primary">广西家乡</span>
        </a>
        <nav class="hidden md:flex items-center space-x-8">
            <a href="#about" class="text-dark hover:text-primary transition-colors font-medium">家乡概况</a>
            <a href="#scenery" class="text-dark hover:text-primary transition-colors font-medium">自然风光</a>
            <a href="#culture" class="text-dark hover:text-primary transition-colors font-medium">民俗文化</a>
            <a href="#food" class="text-dark hover:text-primary transition-colors font-medium">特色美食</a>
            <a href="#contact" class="text-dark hover:text-primary transition-colors font-medium">联系我们</a>
        </nav>
        <button id="menuBtn" class="md:hidden text-dark hover:text-primary focus:outline-none">
            <i class="fa fa-bars text-xl"></i>
        </button>
    </div>
    <div id="mobileMenu" class="md:hidden hidden bg-white border-t border-gray-100 shadow-md">
        <div class="container mx-auto px-4 py-3 flex flex-col space-y-4">
            <a href="#about" class="text-dark hover:text-primary transition-colors py-2 font-medium">家乡概况</a>
            <a href="#scenery" class="text-dark hover:text-primary transition-colors py-2 font-medium">自然风光</a>
            <a href="#culture" class="text-dark hover:text-primary transition-colors py-2 font-medium">民俗文化</a>
            <a href="#food" class="text-dark hover:text-primary transition-colors py-2 font-medium">特色美食</a>
            <a href="#contact" class="text-dark hover:text-primary transition-colors py-2 font-medium">联系我们</a>
        </div>
    </div>
</header>

<!-- 英雄区域 -->
<section class="relative h-screen flex items-center justify-center overflow-hidden">
    <div class="absolute inset-0 z-0">
        <img src="https://picsum.photos/id/1036/1920/1080" alt="广西桂林山水" class="w-full h-full object-cover">
        <div class="absolute inset-0 bg-gradient-to-b from-black/50 to-black/30"></div>
    </div>
    <div class="container mx-auto px-4 z-10 text-center">
        <h1 class="text-[clamp(2.5rem,6vw,4rem)] font-bold text-white mb-6 text-shadow">
            壮美广西 <span class="text-secondary">魅力无限</span>
        </h1>
        <p class="text-[clamp(1rem,3vw,1.25rem)] text-white/90 mb-10 max-w-3xl mx-auto">
            欢迎来到广西，感受山水甲天下的美景和多彩的民族文化
        </p>
        <a href="#about" class="inline-block bg-primary hover:bg-primary/90 text-white font-medium py-3 px-8 rounded-full shadow-lg transform hover:scale-105 transition-all duration-300">
            探索广西 <i class="fa fa-arrow-right ml-2"></i>
        </a>
    </div>
</section>

<!-- 家乡概况 -->
<section id="about" class="py-16 bg-white">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,4vw,2rem)] font-bold text-dark mb-4">家乡概况</h2>
            <div class="w-20 h-1 bg-primary mx-auto mb-6"></div>
            <p class="text-gray-600 max-w-3xl mx-auto">广西壮族自治区，简称桂，是中国五个少数民族自治区之一，风景秀丽、文化多样。</p>
        </div>
        <div class="grid md:grid-cols-2 gap-8 items-center">
            <div class="space-y-6">
                <div class="flex items-start space-x-4">
                    <div class="bg-primary/10 p-3 rounded-full text-primary">
                        <i class="fa fa-map-o text-xl"></i>
                    </div>
                    <div>
                        <h3 class="text-xl font-semibold mb-2">地理位置</h3>
                        <p class="text-gray-600">广西地处祖国南疆，北回归线横贯中部，气候宜人。</p>
                    </div>
                </div>
                <div class="flex items-start space-x-4">
                    <div class="bg-primary/10 p-3 rounded-full text-primary">
                        <i class="fa fa-users text-xl"></i>
                    </div>
                    <div>
                        <h3 class="text-xl font-semibold mb-2">民族文化</h3>
                        <p class="text-gray-600">广西是多民族聚居地，壮族、瑶族、苗族等多个民族和谐共处。</p>
                    </div>
                </div>
            </div>
            <div class="rounded-xl overflow-hidden shadow-xl">
                <img src="https://picsum.photos/id/1039/800/600" alt="广西全景" class="w-full h-auto">
            </div>
        </div>
    </div>
</section>

<!-- 自然风光 -->
<section id="scenery" class="py-16 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,4vw,2rem)] font-bold text-dark mb-4">自然风光</h2>
            <div class="w-20 h-1 bg-primary mx-auto mb-6"></div>
            <p class="text-gray-600 max-w-3xl mx-auto">广西以奇特的喀斯特地貌和清澈的漓江山水闻名于世。</p>
        </div>
        <div class="grid md:grid-cols-3 gap-6">
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1037/600/400" alt="桂林山水" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">桂林山水</h3>
                    <p class="text-gray-600">桂林山水甲天下，以漓江风光和喀斯特地貌著称。</p>
                </div>
            </div>
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1038/600/400" alt="德天瀑布" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">德天瀑布</h3>
                    <p class="text-gray-600">亚洲第一、世界第四大跨国瀑布，气势磅礴。</p>
                </div>
            </div>
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1036/600/400" alt="北海银滩" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">北海银滩</h3>
                    <p class="text-gray-600">以滩长平、沙细白、水温净、浪柔软著称。</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 民俗文化 -->
<section id="culture" class="py-16 bg-white">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,4vw,2rem)] font-bold text-dark mb-4">民俗文化</h2>
            <div class="w-20 h-1 bg-primary mx-auto mb-6"></div>
            <p class="text-gray-600 max-w-3xl mx-auto">广西各民族都有自己独特的文化和传统节日。</p>
        </div>
        <div class="grid md:grid-cols-2 gap-8">
            <div class="rounded-xl overflow-hidden shadow-xl">
                <img src="https://picsum.photos/id/1040/800/600" alt="广西民俗文化" class="w-full h-auto">
            </div>
            <div class="space-y-6">
                <div class="bg-gray-50 p-6 rounded-xl">
                    <h3 class="text-xl font-semibold mb-2">壮族三月三</h3>
                    <p class="text-gray-600">广西壮族自治区最重要的传统节日，人们唱山歌、抛绣球庆祝。</p>
                </div>
                <div class="bg-gray-50 p-6 rounded-xl">
                    <h3 class="text-xl font-semibold mb-2">瑶族盘王节</h3>
                    <p class="text-gray-600">瑶族祭祀祖先盘瓠的重大节日，载歌载舞，祭祀隆重。</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 特色美食 -->
<section id="food" class="py-16 bg-gray-50">
    <div class="container mx-auto px-4">
        <div class="text-center mb-12">
            <h2 class="text-[clamp(1.5rem,4vw,2rem)] font-bold text-dark mb-4">特色美食</h2>
            <div class="w-20 h-1 bg-primary mx-auto mb-6"></div>
            <p class="text-gray-600 max-w-3xl mx-auto">广西美食融合了多民族风味，以鲜、香、酸、辣为特色。</p>
        </div>
        <div class="grid md:grid-cols-3 gap-6">
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1046/600/400" alt="螺蛳粉" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">柳州螺蛳粉</h3>
                    <p class="text-gray-600">以酸、辣、鲜、爽、烫的独特风味闻名全国。</p>
                </div>
            </div>
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1047/600/400" alt="桂林米粉" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">桂林米粉</h3>
                    <p class="text-gray-600">以白、嫩、爽、香的特点闻名全国。</p>
                </div>
            </div>
            <div class="bg-white rounded-xl overflow-hidden shadow-lg">
                <img src="https://picsum.photos/id/1048/600/400" alt="老友粉" class="w-full h-56 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-bold mb-2">南宁老友粉</h3>
                    <p class="text-gray-600">以酸、辣、咸、香兼备的风味著称。</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- 页脚 -->
<footer class="bg-dark text-white py-12">
    <div class="container mx-auto px-4">
        <div class="grid md:grid-cols-4 gap-8">
            <div>
                <h3 class="text-xl font-bold mb-4">广西家乡</h3>
                <p class="text-gray-400 mb-4">探索广西的自然风光和民俗文化。</p>
                <div class="flex space-x-4">
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
                        <i class="fa fa-weixin text-xl"></i>
                    </a>
                    <a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">
                        <i class="fa fa-weibo text-xl"></i>
                    </a>
                </div>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">快速链接</h3>
                <ul class="space-y-2">
                    <li><a href="#about" class="text-gray-400 hover:text-white transition-colors duration-300">家乡概况</a></li>
                    <li><a href="#scenery" class="text-gray-400 hover:text-white transition-colors duration-300">自然风光</a></li>
                    <li><a href="#culture" class="text-gray-400 hover:text-white transition-colors duration-300">民俗文化</a></li>
                </ul>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">旅游资源</h3>
                <ul class="space-y-2">
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">旅游景点</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors duration-300">美食推荐</a></li>
                </ul>
            </div>
            <div>
                <h3 class="text-lg font-semibold mb-4">联系我们</h3>
                <ul class="space-y-2">
                    <li class="flex items-start space-x-3">
                        <i class="fa fa-map-marker text-gray-400 mt-1"></i>
                        <span class="text-gray-400">广西壮族自治区南宁市</span>
                    </li>
                    <li class="flex items-start space-x-3">
                        <i class="fa fa-phone text-gray-400 mt-1"></i>
                        <span class="text-gray-400">+86 771-12345678</span>
                    </li>
                </ul>
            </div>
        </div>
        <div class="border-t border-gray-800 mt-10 pt-6 text-center text-gray-500">
            <p>&copy; 2025 广西家乡介绍网站. 保留所有权利.</p>
        </div>
    </div>
</footer>

<!-- JavaScript -->
<script>
    // 导航栏滚动效果
    const navbar = document.getElementById('navbar');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            navbar.classList.add('shadow-md');
        } else {
            navbar.classList.remove('shadow-md');
        }
    });

    // 移动端菜单
    const menuBtn = document.getElementById('menuBtn');
    const mobileMenu = document.getElementById('mobileMenu');

    menuBtn.addEventListener('click', () => {
        mobileMenu.classList.toggle('hidden');
        menuBtn.innerHTML = mobileMenu.classList.contains('hidden')
            ? '<i class="fa fa-bars text-xl"></i>'
            : '<i class="fa fa-times text-xl"></i>';
    });

    // 平滑滚动
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                window.scrollTo({
                    top: targetElement.offsetTop - 80,
                    behavior: 'smooth'
                });
                if (!mobileMenu.classList.contains('hidden')) {
                    mobileMenu.classList.add('hidden');
                    menuBtn.innerHTML = '<i class="fa fa-bars text-xl"></i>';
                }
            }
        });
    });
</script>
</body>
</html>
