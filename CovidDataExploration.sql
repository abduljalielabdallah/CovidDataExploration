
select *
from PortfolioProjects..CovidDeaths
order by 3,4



select location, date, total_cases, new_cases, total_deaths, population
from PortfolioProjects..CovidDeaths
order by 1,2

--
select location, date, total_cases,  total_deaths, (total_deaths/total_cases)*100 as DeathesPercentage
from PortfolioProjects..CovidDeaths
where location like '%saudi%'
and continent is not null
order by 1,2

--
select location, date,population, total_cases, (total_cases/population)*100 as PercentageOfPopulationInfected
from PortfolioProjects..CovidDeaths
where location like '%saudi%'
order by 1,2


--
select location, population, MAX(total_cases) as HighestInfctionCount,MAX((total_cases/population))*100 as MAXPercentageOfPopulationInfected
from PortfolioProjects..CovidDeaths
Group by location, population
order by MAXPercentageOfPopulationInfected desc
--
select location,max(cast(total_deaths as int)) as TotalDeatheCount
from PortfolioProjects..CovidDeaths
where continent is not null
Group by location
order by TotalDeatheCount desc
--

select continent,max(cast(total_deaths as int)) as TotalDeatheCount
from PortfolioProjects..CovidDeaths
where continent is not  null
Group by continent
order by TotalDeatheCount desc
--

select SUM(new_cases)as total_cases,SUM(CAST (new_deaths as int)) as TotalDeathes,SUM(cast(new_deaths as int))/SUM(new_cases)*100 as DeathPercentage
from PortfolioProjects..CovidDeaths
where continent is not null
order by 1,2



select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
,SUM(convert(int, vac.new_vaccinations)) OVER(partition by dea.location order by dea.location,dea.date) as RolingVaccinated

from PortfolioProjects..CovidDeaths dea
join PortfolioProjects..CovidVaccinations vac
	on dea.location = vac.location
	and dea.date = vac.date 
			where dea.continent is not null
		order by 2,3


--

with PopvsVac (continent,location,date,population,new_vaccinations,RolingVaccinated)
as
(
select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
,SUM(convert(int, vac.new_vaccinations)) OVER(partition by dea.location order by dea.location,dea.date) as RolingVaccinated

from PortfolioProjects..CovidDeaths dea
join PortfolioProjects..CovidVaccinations vac
	on dea.location = vac.location
	and dea.date = vac.date 
			where dea.continent is not null
)	
select *, (RolingVaccinated/population)*100
from PopvsVac



--
drop table if exists #PercentPopulationVaccinated
create table #PercentPopulationVaccinated
(
continent nvarchar(255),
location nvarchar(255),
date datetime,
population numeric,
new_vaccination numeric,
RolingVaccinated numeric,
)
insert into  #PercentPopulationVaccinated




select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
,SUM(convert(int, vac.new_vaccinations)) OVER(partition by dea.location order by dea.location,dea.date) as RolingVaccinated

from PortfolioProjects..CovidDeaths dea
join PortfolioProjects..CovidVaccinations vac
	on dea.location = vac.location
	and dea.date = vac.date 


select *, (RolingVaccinated/population)*100
from  #PercentPopulationVaccinated

---
create view PercentPopulationVaccinated as 
	select dea.continent, dea.location, dea.date, dea.population, vac.new_vaccinations
,SUM(convert(int, vac.new_vaccinations)) OVER(partition by dea.location order by dea.location,dea.date) as RolingVaccinated

from PortfolioProjects..CovidDeaths dea
join PortfolioProjects..CovidVaccinations vac
	on dea.location = vac.location
	and dea.date = vac.date 
 where dea.continent is not null	


 select *
 from PercentPopulationVaccinated